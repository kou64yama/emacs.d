# Loading and evaluation

Source: GNU use-package manual, chapters 1–3 and 4.1:
https://www.gnu.org/software/emacs/manual/html_mono/use-package.html

A declaration names a provided feature, followed by keyword arguments. Without
an autoload trigger or a deferral setting, it normally loads that feature with
`require`. The feature must already be on `load-path` unless the package manager
arranges installation and activation. `use-package emacs` groups settings for
facilities already present in Emacs; it is not an installable package.

## Loading choices

- `:defer t` postpones loading but creates no trigger on its own. A number
  schedules loading after that many seconds of idle time. Set
  `use-package-always-defer` to defer declarations by default.
- `:commands`, `:bind`, `:bind-keymap`, `:hook`, `:mode`, `:interpreter`,
  `:magic`, and `:magic-fallback` can establish autoloads and imply deferral.
  Verify the particular binding's timing, especially for package-local maps.
- `:autoload` registers autoloads for non-interactive functions; `:commands` is
  intended for interactive commands.
- `:demand t` forces immediate loading despite autoload triggers or the global
  deferral default; explicit `:defer t` takes precedence.
- `:after FEATURE` waits for another feature. Lists and nested `:all` / `:any`
  selectors express dependencies. It is not a reliable loading trigger by
  itself; provide one or use `:demand` when necessary.
- `:requires FEATURE` or a list checks `featurep` when the declaration runs; it
  skips the declaration unless all listed features are already loaded. It does
  not wait like `:after`.
- `:no-require t` attaches configuration to a later load without initiating one.
  Use when another mechanism owns loading.
- `:load-path` adds a directory or evaluated directory expression before
  loading. Prefer project-managed, portable paths over machine-specific paths.
- `:disabled t` disables a declaration. `:if`, `:when`, and `:unless` guard
  loading and ordinary configuration. Their interaction with `:preface` and
  `:ensure` depends on `use-package-expand-minimally` and keyword ordering;
  guard the entire declaration with an ordinary `when` if every part must be
  conditional.

## Timing of code

`:preface` establishes definitions needed while compiling or expanding and is
also evaluated when loading. `:init` runs before the feature loads, including
when loading is deferred. `:config` runs after it loads, potentially much later.
Each accepts multiple forms. Put values needed during package initialization in
`:init` and calls requiring the feature in `:config`.

```elisp
(use-package example
  :commands example-open
  :init (setq example-option t)
  :config (example-mode 1))
```

In this project `:ensure nil` avoids queuing built-ins through Elpaca. Elpaca
installation and activation may be asynchronous; `:after` does not by itself
wait for Elpaca's queue. Use the project's Elpaca procedures where waiting is
required.
