# Contributing

Contributions, including bug reports, suggestions, documentation improvements,
and code changes, are welcome.

## Reporting issues

Before opening an issue, check whether one already exists. Include enough detail
to understand the problem, such as the steps to reproduce it, the expected and
actual results, and the relevant environment. Remove any private information
from logs or examples.

## Proposing changes

For a substantial change, open an issue first to discuss the proposed approach.
For a small change, you can open a pull request directly.

For development, use Node.js 22.22.1 or later and run `npm ci` to install
dependencies and enable the Git hooks.

1. Create a branch for your change.
2. Keep the change focused and follow the existing project conventions.
3. Test the change where practical and update documentation as needed.
4. Open a pull request describing what changed, why, and how you verified it.

## Commit messages

Use a Conventional Commits message, for example:

```text
feat: add a command
fix(editor): correct a key binding
```

The commit hook checks only the title. It must use one of `build`, `chore`,
`ci`, `docs`, `feat`, `fix`, `perf`, `refactor`, `revert`, `style`, or `test` as
its type, followed by an optional scope and `!`, a colon, a space, and a
description. The title may contain printable ASCII and tabs and must be at most
50 characters long. Tabs count as one character.
