# Repository Guidelines

## Project Structure

This repository contains a personal Emacs configuration. `early-init.el` sets
early startup options; `init.el` configures packages and behavior. Reusable
Emacs Lisp modules live in `lisp/`, with ERT tests in `tests/`. `elpaca-lock.el`
records package recipes and revisions. `scripts/` contains commit-title
validation and its shell tests. `README.org` documents installation,
prerequisites, and configuration features.

## Development and Checks

- Use Emacs 31.1 or later. Start Emacs with this repository installed as its
  configuration directory; first startup installs Elpaca and packages. Restart
  after changing the configuration.
- Use Node.js 22.22.1 or later and run `npm ci` to install development
  dependencies and enable Git hooks.
- Run `npm run format` to format supported files with Prettier. Review the
  resulting changes before committing.
- Run
  `emacs -Q --batch -L lisp -l tests/macos-appearance-test.el -f ert-run-tests-batch-and-exit`
  for the ERT suite.
- Run `bash scripts/validate-commit-title.test.sh` to test the commit-title
  validator.

## Coding Style and Tests

Follow the surrounding Emacs Lisp conventions and Emacs indentation; use
descriptive, hyphen-separated names. EditorConfig specifies UTF-8, LF endings,
final newlines, and two-space indentation for other files. Add focused ERT tests
under `tests/`, using `*-test.el` filenames and descriptive `ert-deftest` names.
Run the relevant checks and manually verify startup or platform-specific
behavior when applicable; report environments you could not test.

## Dependencies and Configuration

Keep changes reproducible and avoid machine-specific paths. When adding or
updating Elpaca packages, update `elpaca-lock.el` using the workflow in
`README.org`. Update dependency lockfiles and documentation when prerequisites
change. Do not commit local runtime state or private information.

## Commits and Pull Requests

Use Conventional Commits, such as `feat: add a command` or
`fix(editor): correct a key binding`. Titles must be at most 50 characters and
meet the rules in `CONTRIBUTING.md`. Include
`Co-authored-by: codex <codex@openai.com>` in commits containing Codex-created
code. For substantial changes, open an issue first. Keep pull requests focused
and describe what changed, why, and how it was verified; update documentation as
needed.
