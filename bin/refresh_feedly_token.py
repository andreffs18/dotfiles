#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.9"
# dependencies = ["dfindexeddb", "python-snappy", "requests", "zstd"]
# ///
"""
Refreshes the Feedly OAuth token in Bitwarden Secrets Manager by reading the `feedly.session` entry
(field `feedlyToken`) from Chrome's localStorage for https://feedly.com.

Dependencies are declared inline (PEP 723) and resolved by uv on run.
"""
import json
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile

import requests
from dfindexeddb.leveldb.record import FolderReader


FEEDLY_API = "https://cloud.feedly.com/v3"
SECRET_KEY = "FEEDLY_TOKEN"
CHROME_LS = os.path.expanduser(
    "~/Library/Application Support/Google/Chrome/Default/Local Storage/leveldb"
)


def get_token():
    """Read feedlyToken from Chrome's localStorage (copied, as Chrome locks the DB)."""
    with tempfile.TemporaryDirectory() as tmp:
        db = pathlib.Path(tmp) / "leveldb"
        shutil.copytree(CHROME_LS, db)
        records = [
            r.record
            for r in FolderReader(db).GetRecords(use_manifest=True)
            if r.record.key.endswith(b"feedly.session")
        ]
    if not records:
        return None
    latest = max(records, key=lambda r: r.sequence_number)
    return json.loads(latest.value[1:]).get("feedlyToken")  # value[0] is the encoding byte


def verify_token(token):
    """Verify the token is valid by hitting the Feedly profile endpoint."""
    r = requests.get(f"{FEEDLY_API}/profile", headers={"Authorization": f"OAuth {token}"})
    if r.ok:
        print(f"👤 Authenticated as: {r.json().get('email')}")
    return r.ok


def update_bws_secret(token):
    """Set the FEEDLY_TOKEN secret in Bitwarden Secrets Manager (needs BWS_ACCESS_TOKEN with write access)."""
    listed = subprocess.run(["bws", "secret", "list"], capture_output=True, text=True, check=True)
    secret = next((s for s in json.loads(listed.stdout) if s["key"] == SECRET_KEY), None)
    if not secret:
        return False
    subprocess.run(["bws", "secret", "edit", secret["id"], "--value", token, "--output", "none"], check=True)
    return True


def main():
    print("🔑 Reading feedly.session from Chrome localStorage...")
    token = get_token()
    if not token:
        print("❌ feedly.session not found in Chrome localStorage. Make sure you're logged into Feedly in Chrome.")
        sys.exit(1)

    print("🔍 Verifying token against Feedly API...")
    if not verify_token(token):
        print("❌ Token is invalid or expired. Try logging into Feedly in Chrome again.")
        sys.exit(1)

    print("☁️ Updating FEEDLY_TOKEN in Bitwarden...")
    if not update_bws_secret(token):
        print(f"❌ No {SECRET_KEY} secret found in Bitwarden. Create it first, then run this again.")
        sys.exit(1)
    print(f"✅ {SECRET_KEY} updated in Bitwarden")


if __name__ == "__main__":
    main()
