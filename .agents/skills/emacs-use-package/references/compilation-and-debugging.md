# Compilation and diagnosis

Source: GNU use-package manual, chapters 6–7:
https://www.gnu.org/software/emacs/manual/html_mono/use-package.html

For byte-compilation, make use-package and needed macros available at compile
time. `:preface` can supply helper definitions at compile and load time.
`:defines` and `:functions` declare known variables and functions to the
compiler; they suppress warnings and do not create runtime implementations.
`:no-require t` is useful when configuration should wait for another loader.
Check the manual's caveats for byte-compiling `:custom` settings.

For diagnosis, `use-package-verbose`, `use-package-expand-minimally`, and
`debug-on-error` can expose loading and errors. `:catch` customizes error
handling for a declaration; avoid suppressing errors while investigating. Enable
`use-package-compute-statistics` after loading use-package but before evaluating
declarations, then inspect `use-package-report`; use
`use-package-reset-statistics` before repeating a measurement.

Check the actual feature name, `load-path`, trigger, evaluation order, and
package manager state before concluding that a declaration failed. With Elpaca,
inspect the queue and activation status as well as use-package's messages. For
byte-compilation, runtime, GUI, and daemon-specific behavior, verify in the
corresponding environment and report any untested path.
