# Configuration and autoload triggers

Source: GNU use-package manual, chapter 4:
https://www.gnu.org/software/emacs/manual/html_mono/use-package.html

## Keys

`:bind` accepts a key/command pair or a list of pairs. Use `:map MAP` within
that list for a package-local keymap, and `[remap COMMAND]` for remapping.
Global bindings can set up command autoloads; local map bindings must wait for
the map to exist. `:bind*` creates overriding bindings; use them only when that
precedence is intended. `:bind-keymap` and `:bind-keymap*` support prefix
keymaps that cannot be autoloaded like functions. If the keymap itself provides
an autoloadable prefix command, ordinary `:bind` can be used instead.

```elisp
(use-package example
  :bind (("C-c e" . example-open)
         :map example-mode-map
         ("C-c n" . example-next)))
```

Within `:bind`, `:repeat-map MAP` defines a repeat map and assigns repeat
properties to its commands. `:exit`, `:continue`, and `:continue-only` control
whether subsequent commands leave, initiate, or only continue repetition.
`describe-personal-keybindings` shows bindings made using these facilities.

## Hooks and major modes

`:hook` connects a hook name or list of names to functions, with or without
explicit `-hook` suffixes. A bare hook name uses the declaration's mode
function. It sets up autoloading and normally defers loading. Be explicit when
hook and function names do not follow the usual conventions.

`:mode` adds file-name patterns to `auto-mode-alist`; `:interpreter` matches a
script interpreter; `:magic` and `:magic-fallback` match file contents. A string
may use the conventional package mode, or an association can specify another
mode. Magic fallback has lower priority than filename matching. These keywords
establish autoloads for their modes.

## Options, faces, and mode-line labels

`:custom` sets user options using Customize machinery and their setters. Values
are not saved to `custom-file`; avoid configuring the same option in both
places. Check the manual's byte-compilation caveat when compiling init files.
`:custom-face` supplies face specifications, optionally with display conditions;
like `:custom`, it can conflict with separate Customize settings.

```elisp
(use-package emacs
  :ensure nil
  :custom (tool-bar-mode nil)
  :custom-face (default ((((type graphic)) (:family "Cica")))))
```

`:diminish` and `:delight` change minor-mode labels using their respective
external packages. They are optional extensions, not built-in functionality;
install and load the corresponding integration before relying on them.
