# Global instructions

These are my standards, conventions and guidelines which are loaded in every project. 
These override default behavior! 

---

## Git, commits and merge requests
- **No attribution, ever.** Never add a `Co-Authored-By` trailer to commit messages, and never add "Generated with X" to MR/PR descriptions. This overrides the default attribution text.
- **One commit per MR.** When a change is needed after the commit exists (tweak, review feedback, a limit change), amend or squash into that commit and `git push --force-with-lease`. Don't stack "fix ..." commits on top. 
- **Commit messages:** should be a plain subject line, then a short body when it helps. The body describes the final state and the changes, not the history.
- **Use `glab`** (GitLab CLI) for every MR interaction: create, list, view, update. Check `glab mr list --source-branch <branch>` first so you don't open a duplicate.
- **Use `gh`** (Github CLI) if we're working with PRs. Same as above.
- **Merge requests are not drafts.** Don't pass `--draft` to `glab mr create` or "Draft:" on the MR/PR titles.
- **Stacked MRs.** Unless stated, start follow-up work on a new branch created from the branch currently being worked on (not from the default branch), and open its MR targeting that parent branch. Flow should be: `git checkout -b <new>`, one commit, `git push -u origin <new>`, `glab mr create --source-branch <new> --target-branch <parent>`.
- **MR text:** brief title, short plain-text description, then share the MR link. Update the MR title/description to match.
- **Don't commit or push unless asked.** When asked to commit only part of the working tree, stage specific files and leave unrelated local changes alone.

## Code style for Python
- **Pass every argument by keyword** in function and method calls: `function(arg1=value1, arg2=value2)`, not `function(value1, value2)`, except for calls that can't take keywords (ie: `dict.get("key")`). When a keyword call is too long for the line limit, put one argument per line.
- **Prefer the simpler, shorter implementation** (e.g. a declarative pydantic `Field(ge=1, le=...)` over hand-written validation).
- **Python tooling:** `uv` for dependencies and lockfile; `ruff` for lint and format (replaces flake8/black/isort).
  Default ruff config:
  ```toml
  [tool.ruff]
  line-length = 120
  [tool.ruff.lint]
  select = ["F", "E", "W", "I001"]
  [tool.ruff.lint.isort]
  force-single-line = true      # one import per line
  [tool.ruff.format]
  docstring-code-format = true
  ```
- **Packages need an `__init__.py`** in every folder that should be importable. Import via the package path (`app.x.y`), not bare sibling imports.

## Testing
- **Run tests, lint and coverage the way the repo's Makefile/docker-compose does** (see per-project notes: some repos require Docker). Check the `README.md`, `AGENTS.md`, `Makefile` for the target first. If you're told to stop running tests, stop and ask before running them again.
- Verify and report faithfully: if tests fail or something wasn't run, say so with the output.

## Environment notes
- **Apple Silicon Mac:** amd64-only images (e.g. the internal ECR mirror) segfault under QEMU when they run native extensions (pyarrow, ruff, torch). Quick fix is to change the Dockerfile to use the equivalent dockerhub python image. Comment the one from ECR and add the dockerhub below. This should let you run the project under docker. 

---

## cmux todo list and TODO.md

- Every item on the cmux todo list (`cmux todo ...`) has a matching entry in the project's `TODO.md` (repo root). `TODO.md` carries the extra context (branch, MR, notes, open questions) so work can resume after a session is closed.
- **Mark items as we work:** `cmux todo start` when starting, `cmux todo check` when the work is done (MR opened/pushed). Checking moves the item to the bottom and shifts indexes: run `cmux todo list` right before each operation.
- **At session start and before any todo operation:** read `TODO.md` and `cmux todo list`. If `TODO.md` differs (order, text or state), refresh the cmux panel from it with `cmux todo set` (JSON array of `{text, state, id}`; keep ids from `cmux todo list --json`), then apply my change and rewrite both. The line order in `TODO.md` is the priority order.
- **Open the todo panel:** after creating or changing todo items, run `cmux todo open` so the panel is visible. Then move it into its own left pane: find the `workspaceTodo` surface with `cmux list-panels` and run `cmux split-off --surface <surface> left --focus false`. Skip the move if that surface is already in a pane to the left of the others (check `cmux list-panes`).
- The user owns adding/removing items from `TODO.md` directly; don't add or remove unless asked. `TODO.md` stays untracked unless told otherwise!
