---
name: emacs-invoke
description: >-
  Run Emacs or emacsclient to evaluate Emacs Lisp, inspect an existing Emacs
  session, or perform batch operations for this project. Use when a task
  requires invoking either executable.
---

# Invoke Emacs

Choose the process according to the task and report which environment was used:

- For isolated, noninteractive Lisp evaluation, use:
  `emacs --quick --batch --eval '(...)'`. Batch mode does not load the normal
  init files; `--quick` also avoids site and user startup files. Print values
  explicitly with `prin1` or `princ`.
- For the state of an already running Emacs, use `emacsclient --eval '(...)'`.
  This evaluates in the live server and can change its state; keep inspection
  forms read-only unless the requested task calls for a change. Use
  `--socket-name NAME` when the intended server has a nondefault name.
- To visit a file in an existing server without waiting for the buffer to be
  closed, use `emacsclient --no-wait FILE` when the user requests it.

Resolve executables through the environment or the project's tool configuration;
do not hard-code installation paths. Check availability and report connection or
startup errors. Do not silently substitute a clean batch process for a live
server, or vice versa: their configuration, packages, buffers, and results can
differ. Do not start or stop a daemon just to make a connection succeed unless
the task calls for it.

For multi-form or complex Lisp, put the code in a temporary `.el` file and use
`emacs --quick --batch --load FILE`; avoid fragile shell interpolation. A clean
batch session does not validate the user's normal configuration. When the task
requires that configuration, identify and explicitly load the appropriate
project files and dependencies, account for their possible side effects, and
explain any setup that could not be reproduced. For Elpaca-specific diagnosis or
reproduction, also use the relevant project skill.
