# Installation and extensions

Source: GNU use-package manual, chapter 5 and appendix A:
https://www.gnu.org/software/emacs/manual/html_mono/use-package.html

`:ensure t` asks the configured use-package ensure function to install the
feature's package. A package name can be supplied when it differs from the
feature. `use-package-always-ensure` changes the default; `:ensure nil` opts
out. Standard package.el and third-party managers can interpret installation and
timing differently. In this repository, check Elpaca's integration and recipes
instead of assuming package.el behavior.

`:pin` selects a package archive under the standard package.el integration;
verify support before using it with another manager. `:vc` requests a package-vc
installation and accepts the supported repository and revision specification on
Emacs versions that provide this feature. `:rev :newest` selects the latest
commit; the default selects the latest release. Do not assume an Elpaca recipe
is interchangeable with `:vc` or `:pin`.

`:ensure-system-package` is supplied by a separate integration, not core
use-package. It can check executables and, with additional configuration, launch
installation commands. Inspect the extension, supported platforms, installation
method, and authorization before using it. A package declaration alone must not
silently install system tools.

Keyword extensions register a keyword and implement its normalization and
handler functions, integrating with use-package's keyword order. Add a custom
extension only when its benefit warrants maintaining it, and use the manual's
extension example and the installed source to check the version-specific API.
`diminish` and `delight` are also optional integrations.
