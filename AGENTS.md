# Shared workspace instructions

This file is the authoritative instruction source for every agent working in this repository (Claude Code, Codex, Copilot). `CLAUDE.md` and `.github/copilot-instructions.md` point here; Codex reads this file directly.

## Scope

- Advent of Code 2026 solutions in Python, Groovy, Clojure and Rebol. Do not add other languages unasked.
- Layout: `dayNN/{python,groovy,clojure,rebol}/`, one solution per language per day. Create a language directory only when writing a solution in it.
- Puzzle inputs are stored in `inputs.md`, are personal and gitignored. Never commit, print or paste them, and never fetch them with session cookies.
- Do not invent puzzle text, answers or day counts. Read the puzzle from the user or from `https://adventofcode.com/2026/day/N`.

## CI task ownership

- `mise run ci` is the project check entry point. Task implementations live in [`justfile`](justfile); tool versions and task entry points live in [`mise.toml`](mise.toml).
- Linters run through Prek (`just lint`); never call one directly. Hook definitions live in [`.pre-commit-config.yaml`](.pre-commit-config.yaml).
- Extend `just test` for language-specific checks when they apply. Keep implementation details in the owning config files rather than duplicating them here.

## Languages

- Python: `uv run`, ruff for lint and format, 4-space indent.
- Groovy: 4-space indent; run scripts with `groovy`.
- Clojure: clj-kondo for lint, 2-space indent; run with `clojure` (deps.edn) or `bb` if babashka is added.
- Rebol: Rebol3 via mise (`rebol3`).
- A new file type updates `.editorconfig`, `.gitattributes` and `.gitignore` in the same change.

## Running solutions

Run a day's solution with `just day N [LANGUAGE]`; Groovy is the default. For example,
`just day 2 python` runs Day 2 in Python and `just day 1 clojure` runs Day 1 in Clojure.
Day numbers `1` and `01` both select `day01`.

Keep a bullet list of daily solutions in `README.md`; each item must link directly to its source file (for example, `[Day 1 (Groovy)](day01/groovy/solution.groovy)`). Update the list whenever a solution is added, moved, or removed.

## Herdr and harnesses

Operating details, launch profiles and `hc` commands are in the sibling [Herdr guide](../HERDR-GUIDE.md); do not copy them here.

- One Herdr space for this repository, one tab per day or task. A concurrent writer in the same repository gets its own worktree through **New worktree…**; a single writer stays in the checkout.
- Launch agents with the supervised or plan profiles by default (Claude `--permission-mode manual` or `plan`, Codex `--ask-for-approval on-request --sandbox workspace-write`, Copilot `--mode interactive`). Never use Claude `bypassPermissions`, Codex unrestricted flags, or Copilot `--allow-all`/`--yolo`.
- Resume from the same checkout with the harness's own command: `claude --continue`, `codex resume --last`, `copilot --continue`.
- Hand work between agents through the repository (committed files), not by pasting inputs or secrets between terminals.
