---
name: emacs-use-package
description: >-
  Configure Emacs or its packages with use-package in this project. Use when
  writing, reviewing, or debugging use-package declarations and their loading or
  Elpaca integration.
---

# Configure Emacs with use-package

Consult the current use-package manual for the relevant keywords:
https://www.gnu.org/software/emacs/manual/html_mono/use-package.html Verify the
installed version when behavior depends on it. Inspect the existing
initialization and preserve the user's chosen package manager, startup order,
and configuration.

- Place declarations after the Elpaca bootstrap and use-package setup.
- Use `(use-package emacs ...)` for settings already available in Emacs itself;
  `emacs` is an always-provided feature, not a package to install.
- Use `:ensure nil` for built-in features when Elpaca's use-package integration
  may otherwise try to install them. For external packages, use the project's
  Elpaca conventions and confirm that their recipes and dependencies exist.
- Put forms needed before a feature loads in `:init`, and forms requiring the
  feature in `:config`. Use `:preface` for definitions needed during macro
  expansion. `:config` runs after the feature loads, not necessarily at startup.
- Choose `:hook`, `:bind`, or another appropriate autoload trigger for deferred
  loading. Use `:demand t` when immediate loading is required despite deferral;
  `:after` sets ordering but is not itself a reliable loading trigger. Without
  deferral, use-package normally loads the feature immediately.
- Elpaca processes installation and activation asynchronously. Do not assume
  queued packages or their configuration have completed during init; use the
  appropriate Elpaca synchronization mechanism when a dependency requires it.

Use the `emacs-invoke` skill to verify the declaration in a suitable Emacs
environment. A clean batch session can check built-in features, but does not
establish that Elpaca integration or graphical behavior works. Report any
environment or startup path that could not be checked.

## References

Read only the relevant reference for the task. These summarize the official
manual; consult the manual and the installed version for exact syntax or
version-specific behavior.

- [Loading and evaluation](references/loading.md): deferral, conditions,
  ordering, autoloads, and code timing.
- [Configuration](references/configuration.md): keys, hooks, modes, options,
  faces, and mode-line integrations.
- [Installation and extensions](references/install-and-extensions.md): package
  managers, system dependencies, and extension keywords.
- [Compilation and debugging](references/compilation-and-debugging.md):
  byte-compilation, diagnostics, and statistics.
