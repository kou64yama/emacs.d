;;; init.el --- GNU Emacs configuration  -*- lexical-binding: t; -*-

(when (version< emacs-version "31.1")
  (error "This configuration requires Emacs 31.1 or later"))

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; Add Homebrew's CA bundle when it is available.
(require 'gnutls)
(dolist (prefix (delete-dups (delq nil (list (getenv "HOMEBREW_PREFIX")
                                             "/opt/homebrew" "/usr/local"))))
  (let ((cert (expand-file-name "etc/ca-certificates/cert.pem" prefix)))
    (when (file-readable-p cert)
      (add-to-list 'gnutls-trustfiles cert t))))

;;; Package management

;; Install Elpaca ( https://github.com/progfolio/elpaca )

(defvar elpaca-installer-version 0.12)
(defvar elpaca-directory (expand-file-name "elpaca/" user-emacs-directory))
(defvar elpaca-builds-directory (expand-file-name "builds/" elpaca-directory))
(defvar elpaca-sources-directory (expand-file-name "sources/" elpaca-directory))
(defvar elpaca-lock-file (expand-file-name "elpaca-lock.el" user-emacs-directory))
(defvar elpaca-order '(elpaca :repo "https://github.com/progfolio/elpaca.git"
                              :depth nil :inherit ignore
                              :files (:defaults "elpaca-test.el" (:exclude "extensions"))
                              :build (:not elpaca-activate)))
(let* ((lock (with-temp-buffer
               (insert-file-contents elpaca-lock-file)
               (read (current-buffer))))
       (ref (plist-get (plist-get (cdr (assq 'elpaca lock)) :recipe) :ref)))
  (unless (and (stringp ref) (string-match-p "\\`[[:xdigit:]]\\{40\\}\\'" ref))
    (error "Elpaca lock file is missing a valid Elpaca commit"))
  (setcdr elpaca-order (plist-put (cdr elpaca-order) :ref ref)))
(let* ((repo  (expand-file-name "elpaca/" elpaca-sources-directory))
       (build (expand-file-name "elpaca/" elpaca-builds-directory))
       (order (cdr elpaca-order))
       (default-directory repo))
  (add-to-list 'load-path (if (file-exists-p build) build repo))
  (unless (file-exists-p repo)
    (make-directory repo t)
    (when (<= emacs-major-version 28) (require 'subr-x))
    (condition-case-unless-debug err
        (if-let* ((buffer (pop-to-buffer-same-window "*elpaca-bootstrap*"))
                  ((zerop (apply #'call-process `("git" nil ,buffer t "clone"
                                                  ,@(when-let* ((depth (plist-get order :depth)))
                                                      (list (format "--depth=%d" depth) "--no-single-branch"))
                                                  ,(plist-get order :repo) ,repo))))
                  ((zerop (call-process "git" nil buffer t "checkout"
                                        (or (plist-get order :ref) "--"))))
                  (emacs (concat invocation-directory invocation-name))
                  ((zerop (call-process emacs nil buffer nil "-Q" "-L" "." "--batch"
                                        "--eval" "(byte-recompile-directory \".\" 0 'force)")))
                  ((require 'elpaca))
                  ((elpaca-generate-autoloads "elpaca" repo)))
            (progn (message "%s" (buffer-string)) (kill-buffer buffer))
          (error "%s" (with-current-buffer buffer (buffer-string))))
      ((error) (warn "%s" err) (delete-directory repo 'recursive))))
  (unless (require 'elpaca-autoloads nil t)
    (require 'elpaca)
    (elpaca-generate-autoloads "elpaca" repo)
    (let ((load-source-file-function nil)) (load "./elpaca-autoloads"))))
(add-hook 'after-init-hook #'elpaca-process-queues)
(elpaca `(,@elpaca-order))

;; Install use-package support
(elpaca elpaca-use-package
  ;; Enable use-package :ensure support for Elpaca.
  (elpaca-use-package-mode))
(elpaca-wait)

;; Import the shell environment before configuring external tools.
(use-package exec-path-from-shell
  :ensure (:host github :repo "purcell/exec-path-from-shell" :wait t)
  :demand t
  :config
  (when (or (daemonp) (memq window-system '(mac ns x pgtk)))
    (exec-path-from-shell-initialize)))

;;; Notifications

(use-package alert
  :ensure (:host github :repo "jwiegley/alert")
  :demand t
  :config
  (pcase system-type
    ('darwin (setq alert-default-style 'osx-notifier))
    ('gnu/linux (setq alert-default-style 'libnotify))))

;;; Editing and appearance

;; Center text in the current buffer.
(use-package olivetti
  :ensure (:host github :repo "rnkn/olivetti")
  :commands olivetti-mode)

;; Configure editing defaults and frame appearance.
(use-package emacs
  :ensure nil
  :custom
  (column-number-mode t)
  (fill-column 80)
  (frame-resize-pixelwise t)
  (indent-tabs-mode nil)
  (make-backup-files nil)
  (inhibit-startup-screen t)
  (window-sides-vertical t)
  (tool-bar-mode nil)
  (scroll-bar-mode nil)
  (horizontal-scroll-bar-mode nil)
  :config
  ;; あのイーハトーヴォのすきとおった風、夏でも底に冷たさをもつ青いそら、
  ;; うつくしい森で飾られたモリーオ市、郊外のぎらぎらひかる草の波。
  (defconst my/font-family "Cica")

  ;; Set the face and Japanese fontset for each graphical frame.
  (defun my/set-frame-font (frame)
    (when (display-graphic-p frame)
      (with-selected-frame frame
        (when (find-font (font-spec :family my/font-family))
          (set-face-attribute 'default frame :family my/font-family :height 140)
          (dolist (script '(han kana japanese-jisx0208))
            (set-fontset-font nil script (font-spec :family my/font-family)
                              frame 'prepend))))))
  (add-hook 'after-make-frame-functions #'my/set-frame-font)
  (mapc #'my/set-frame-font (frame-list))

  ;; Show the menu bar only in macOS graphical frames.
  (defun my/set-frame-menu-bar (frame)
    (set-frame-parameter
     frame 'menu-bar-lines
     (if (and (eq system-type 'darwin) (display-graphic-p frame)) 1 0)))
  (add-hook 'after-make-frame-functions #'my/set-frame-menu-bar)
  (mapc #'my/set-frame-menu-bar (frame-list)))

;; Scroll precisely with the mouse wheel or trackpad.
(use-package pixel-scroll
  :ensure nil
  :config
  (pixel-scroll-precision-mode 1))

;; Enable mouse input in compatible terminal frames.
(use-package xt-mouse
  :ensure nil
  :config
  (xterm-mouse-mode 1))

;; Enable the Kitty keyboard protocol in compatible terminals.
(use-package kkp
  :ensure (:host github :repo "benotn/kkp")
  :demand t
  :config
  (global-kkp-mode 1))

;; Insert matching delimiters automatically.
(use-package elec-pair
  :ensure nil
  :config
  (electric-pair-mode 1))

;; Move the current line or active region.
(use-package drag-stuff
  :ensure (:host github :repo "rejeep/drag-stuff.el")
  :demand t
  :config
  (drag-stuff-global-mode 1)
  (drag-stuff-define-keys))

;; Expand the selection by semantic units.
(use-package expand-region
  :ensure (:host github :repo "magnars/expand-region.el")
  :bind ("C-=" . er/expand-region))

;; Edit matching occurrences together.
(use-package multiple-cursors
  :ensure (:host github :repo "magnars/multiple-cursors.el")
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)
         ("C-c C-<" . mc/mark-all-like-this)))

;; Detect macOS appearance changes.
(use-package macos-appearance
  :ensure nil
  :hook (elpaca-after-init . macos-appearance-mode))

;; Keep Catppuccin in sync with the macOS light or dark appearance.
(use-package catppuccin-theme
  :ensure (:host github :repo "catppuccin/emacs")
  :no-require t
  :config
  (defun my/set-catppuccin-appearance (appearance)
    "Set the Catppuccin flavor for APPEARANCE."
    (pcase appearance
      ('light (setq catppuccin-flavor 'latte))
      ('dark (setq catppuccin-flavor 'mocha)))
    (catppuccin-reload))
  (add-hook 'macos-appearance-change-functions #'my/set-catppuccin-appearance)
  (load-theme 'catppuccin 'no-confirm))

;; Show buffer and editor status in the mode line.
(use-package doom-modeline
  :ensure (:host github :repo "seagle0128/doom-modeline")
  :demand t
  :config
  (doom-modeline-mode 1))

;; Apply per-project EditorConfig settings.
(use-package editorconfig
  :ensure nil
  :config
  (editorconfig-mode 1))

;; Preserve recent files, minibuffer history, and file positions across sessions.
(use-package recentf
  :ensure nil
  :config
  (recentf-mode 1))

(use-package savehist
  :ensure nil
  :config
  (savehist-mode 1))

(use-package saveplace
  :ensure nil
  :config
  (save-place-mode 1))

;;; Key discovery

(use-package which-key
  :ensure nil
  :config
  (which-key-mode 1))

;;; Package compatibility

(use-package compat
  :ensure (:host github :repo "emacs-compat/compat")
  :defer t)

;;; In-buffer completion

(use-package corfu
  :ensure (:host github :repo "minad/corfu"
           :files (:defaults "extensions/*.el"))
  :config
  (global-corfu-mode 1)
  (require 'corfu-history)
  (require 'corfu-mouse)
  (corfu-history-mode 1)
  (corfu-mouse-mode 1))

(use-package cape
  :ensure (:host github :repo "minad/cape")
  :bind ("C-c p" . cape-prefix-map)
  :init
  (add-hook 'completion-at-point-functions #'cape-file t)
  (add-hook 'completion-at-point-functions #'cape-dabbrev t))

(use-package nerd-icons
  :ensure (:host github :repo "rainstormstudio/nerd-icons.el"
           :files (:defaults "data"))
  :defer t)

(use-package nerd-icons-corfu
  :ensure (:host github :repo "LuigiPiucco/nerd-icons-corfu")
  :after corfu
  :demand t
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

;;; Templates

(use-package tempel
  :ensure (:host github :repo "minad/tempel")
  :bind (("M-+" . tempel-complete)
         ("M-*" . tempel-insert))
  :init
  (defun my/tempel-setup-capf ()
    "Offer exact template matches before other completion sources."
    (add-hook 'completion-at-point-functions #'tempel-expand nil t))
  (add-hook 'conf-mode-hook #'my/tempel-setup-capf)
  (add-hook 'prog-mode-hook #'my/tempel-setup-capf)
  (add-hook 'text-mode-hook #'my/tempel-setup-capf))

(use-package tempel-collection
  :ensure (:host github :repo "Crandel/tempel-collection"
           :files (:defaults "templates"))
  :after tempel
  :demand t)

;;; Minibuffer completion and search

(use-package vertico
  :ensure (:host github :repo "minad/vertico")
  :config
  (vertico-mode 1))

(use-package posframe
  :ensure (:host github :repo "tumashu/posframe")
  :defer t)

(use-package vertico-posframe
  :ensure (:host github :repo "tumashu/vertico-posframe")
  :after vertico
  :demand t
  :config
  (vertico-posframe-mode 1))

(use-package orderless
  :ensure (:host github :repo "oantolin/orderless")
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles basic partial-completion))))
  (completion-pcm-leading-wildcard t))

(use-package marginalia
  :ensure (:host github :repo "minad/marginalia")
  :bind (:map minibuffer-local-map
         ("M-A" . marginalia-cycle))
  :config
  (marginalia-mode 1))

(use-package embark
  :ensure (:host github :repo "oantolin/embark")
  :bind (("C-." . embark-act)
         ("C-;" . embark-dwim)
         ("C-h B" . embark-bindings)))

(use-package consult
  :ensure (:host github :repo "minad/consult")
  :bind (("C-c M-x" . consult-mode-command)
         ("C-c h" . consult-history)
         ("C-c k" . consult-kmacro)
         ("C-c m" . consult-man)
         ("C-c i" . consult-info)
         ([remap Info-search] . consult-info)
         ("C-x M-:" . consult-complex-command)
         ("C-x b" . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x 5 b" . consult-buffer-other-frame)
         ("C-x t b" . consult-buffer-other-tab)
         ("C-x r b" . consult-bookmark)
         ("C-x p b" . consult-project-buffer)
         ("M-#" . consult-register-load)
         ("M-'" . consult-register-store)
         ("C-M-#" . consult-register)
         ("M-y" . consult-yank-pop)
         ("M-g e" . consult-compile-error)
         ("M-g r" . consult-grep-match)
         ("M-g f" . consult-flymake)
         ("M-g g" . consult-goto-line)
         ("M-g M-g" . consult-goto-line)
         ("M-g o" . consult-outline)
         ("M-g m" . consult-mark)
         ("M-g k" . consult-global-mark)
         ("M-g i" . consult-imenu)
         ("M-g I" . consult-imenu-multi)
         ("M-s d" . consult-find)
         ("M-s c" . consult-locate)
         ("M-s g" . consult-grep)
         ("M-s G" . consult-git-grep)
         ("M-s r" . consult-ripgrep)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         ("M-s k" . consult-keep-lines)
         ("M-s u" . consult-focus-lines)
         ("M-s e" . consult-isearch-history)
         :map isearch-mode-map
         ("M-e" . consult-isearch-history)
         ("M-s e" . consult-isearch-history)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         :map minibuffer-local-map
         ("M-s" . consult-history)
         ("M-r" . consult-history)))

(use-package embark-consult
  :ensure (:host github :repo "oantolin/embark"
           :files ("embark-consult.el"))
  :after (embark consult)
  :demand t)

;;; Tasks and notes

(use-package org
  :ensure nil
  :hook (org-mode . olivetti-mode)
  :bind (("C-c a" . org-agenda)
         ("C-c c" . org-capture))
  :init
  (setq org-directory (expand-file-name "~/org/")
        org-hide-emphasis-markers t
        org-startup-folded 'fold
        org-agenda-files (list (expand-file-name "inbox.org" org-directory)
                               (expand-file-name "tasks.org" org-directory))
        org-capture-templates
        `(("i" "Inbox" entry (file ,(expand-file-name "inbox.org" org-directory))
           "* %?\n:PROPERTIES:\n:ID: %(progn (require 'org-id) (let ((org-id-method 'uuid)) (org-id-new)))\n:END:\n")
          ("t" "Task" entry (file ,(expand-file-name "tasks.org" org-directory))
           "* TODO %?\n:PROPERTIES:\n:ID: %(progn (require 'org-id) (let ((org-id-method 'uuid)) (org-id-new)))\n:END:\n")))
  (make-directory org-directory t)
  (unless (file-exists-p (car org-agenda-files))
    (write-region "" nil (car org-agenda-files) nil 'silent nil 'excl))
  :config
  (defun my/org-html-style-head (_info)
    "Return the Org stylesheet as an HTML style element.
INFO is the export state supplied by Org."
    (with-temp-buffer
      (insert-file-contents (expand-file-name "css/org-export.css"
                                              user-emacs-directory))
      (concat "<style type=\"text/css\">\n" (buffer-string) "\n</style>")))
  (setq org-html-head #'my/org-html-style-head
        org-html-head-include-default-style nil))

(use-package org-agenda-alert
  :ensure nil
  :after alert
  :demand t
  :config
  (my/org-agenda-alert-start))

(use-package org-ql
  :ensure (:host github :repo "alphapapa/org-ql")
  :commands (org-ql-search))

(use-package org-modern
  :ensure (:host github :repo "minad/org-modern")
  :custom
  (org-modern-star 'replace)
  :hook ((org-mode . org-modern-mode)
         (org-agenda-finalize . org-modern-agenda)))

(use-package org-appear
  :ensure (:host github :repo "awth13/org-appear")
  :hook (org-mode . org-appear-mode))

(use-package org-bars
  :ensure (:host github :repo "tonyaldon/org-bars")
  :commands org-bars-mode
  :init
  (setq org-bars-with-dynamic-stars-p nil)
  :preface
  (defun my/org-bars-maybe-enable ()
    "Enable Org bars when the display supports XPM images."
    (when (and (display-graphic-p) (image-type-available-p 'xpm))
      (org-bars-mode 1)))
  :hook (org-mode . my/org-bars-maybe-enable))

(use-package org-roam
  :ensure (:host github :repo "org-roam/org-roam")
  :demand t
  :bind (("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert))
  :init
  (setq org-roam-directory (expand-file-name "roam/" org-directory))
  (make-directory org-roam-directory t)
  :config
  (org-roam-db-autosync-mode 1))

(use-package org-roam-ui
  :ensure (:host github :repo "org-roam/org-roam-ui"
           :files (:defaults "out"))
  :bind ("C-c n u" . org-roam-ui-mode)
  :init
  (setq httpd-host 'local))

;;; File synchronization

;; Refresh unmodified buffers when their files change on disk.
(use-package autorevert
  :ensure nil
  :config
  (global-auto-revert-mode 1))

;;; Version control

(use-package magit
  :ensure (:host github :repo "magit/magit")
  :bind ("C-x g" . magit-status))

(use-package diff-hl
  :ensure (:host github :repo "dgutov/diff-hl")
  :demand t
  :hook (magit-post-refresh . diff-hl-magit-post-refresh)
  :config
  (global-diff-hl-mode 1))

;;; Language support

;; Edit Markdown files.
(use-package markdown-mode
  :ensure (:host github :repo "jrblevin/markdown-mode")
  :hook (markdown-mode . olivetti-mode)
  :custom
  (markdown-css-paths (list (expand-file-name "css/markdown-preview.css" user-emacs-directory)))
  (markdown-command #'my-markdown-pandoc)
  (markdown-header-scaling t)
  (markdown-enable-math t)
  (markdown-enable-html t)
  (markdown-fontify-code-blocks-natively t)
  (markdown-live-preview-delete-export 'delete-on-destroy)
  :config
  (defun my-markdown-restore-header-scaling (_theme)
    "Restore Markdown heading scaling after enabling THEME."
    (when markdown-header-scaling
      (markdown-update-header-faces markdown-header-scaling)))
  (add-hook 'enable-theme-functions #'my-markdown-restore-header-scaling)
  (defun my-markdown-pandoc (begin end output-buffer)
    "Convert Markdown between BEGIN and END to HTML in OUTPUT-BUFFER."
    (let* ((title (if buffer-file-name
                      (file-name-base buffer-file-name)
                    (buffer-name)))
           (args (append '("--from=markdown" "--to=html5" "--standalone"
                           "--embed-resources")
                         (list (concat "--lua-filter="
                                       (expand-file-name "pandoc/markdown-title.lua"
                                                         user-emacs-directory))
                               (concat "--metadata=preview-fallback-title:" title))
                         (mapcar (lambda (path) (concat "--css=" path))
                                 markdown-css-paths)))
           (status (apply #'call-process-region begin end "pandoc" nil
                          (list output-buffer nil) nil args)))
      (unless (eq status 0)
        (user-error "Pandoc failed with exit code %s" status))))
  (defvar-local my-markdown-live-preview-file nil
    "Temporary HTML file for the current Markdown buffer's live preview.")
  (defun my-markdown-live-preview-filename ()
    "Return a temporary HTML filename for the current Markdown buffer."
    (when buffer-file-name
      (or my-markdown-live-preview-file
          (setq my-markdown-live-preview-file
                (make-temp-file "markdown-preview-" nil ".html")))))
  (advice-add 'markdown-live-preview-get-filename :override
              #'my-markdown-live-preview-filename))

;; Configure the built-in parser and language client.
(use-package treesit
  :ensure nil
  :custom
  (treesit-language-source-alist
   '((bash "https://github.com/tree-sitter/tree-sitter-bash" "v0.25.1")
     (css "https://github.com/tree-sitter/tree-sitter-css" "v0.25.0")
     (html "https://github.com/tree-sitter/tree-sitter-html" "v0.23.2")
     (javascript "https://github.com/tree-sitter/tree-sitter-javascript" "v0.25.0")
     (json "https://github.com/tree-sitter/tree-sitter-json" "v0.24.8")
     (toml "https://github.com/tree-sitter-grammars/tree-sitter-toml" "v0.7.0")
     (tsx "https://github.com/tree-sitter/tree-sitter-typescript" "v0.23.2" "tsx/src")
     (typescript "https://github.com/tree-sitter/tree-sitter-typescript" "v0.23.2" "typescript/src")))
  (treesit-auto-install-grammar 'always)
  (treesit-enabled-modes '(bash-ts-mode css-ts-mode js-ts-mode json-ts-mode
                           mhtml-ts-mode toml-ts-mode tsx-ts-mode typescript-ts-mode)))

(use-package eglot
  :ensure nil
  :hook ((bash-ts-mode . eglot-ensure)
         (css-ts-mode . eglot-ensure)
         (js-ts-mode . eglot-ensure)
         (json-ts-mode . eglot-ensure)
         (mhtml-ts-mode . eglot-ensure)
         (toml-ts-mode . eglot-ensure)
         (tsx-ts-mode . eglot-ensure)
         (typescript-ts-mode . eglot-ensure)
         (markdown-mode . eglot-ensure))
  :config
  (setq eglot-server-programs
   '((bash-ts-mode . ("npx" "--yes" "--package=bash-language-server@5.8.1" "bash-language-server" "start"))
     ((js-ts-mode tsx-ts-mode typescript-ts-mode) .
      ("npx" "--yes" "--package=typescript-language-server@5.3.0" "--package=typescript@5.9.3" "typescript-language-server" "--stdio"))
     (css-ts-mode . ("npx" "--yes" "--package=vscode-langservers-extracted@4.10.0" "vscode-css-language-server" "--stdio"))
     (json-ts-mode . ("npx" "--yes" "--package=vscode-langservers-extracted@4.10.0" "vscode-json-language-server" "--stdio"))
     (mhtml-ts-mode . ("npx" "--yes" "--package=vscode-langservers-extracted@4.10.0" "vscode-html-language-server" "--stdio"))
     (toml-ts-mode . ("uvx" "tombi@1.12.9" "lsp"))
     (markdown-mode . ("marksman" "server")))))

;;; Terminal

;; Run a terminal inside Emacs.
(use-package ghostel
  :ensure (:host github :repo "dakra/ghostel"
           :files (:defaults "etc" "src" "vendor" "build.zig" "build.zig.zon" "symbols.map"))
  :commands (ghostel)
  :custom
  (ghostel-module-directory (expand-file-name "ghostel/" user-emacs-directory)))

;;; Coding agents

;; Interact with ACP-compatible coding agents.
(use-package agent-shell
  :ensure (:host github :repo "xenodium/agent-shell")
  :commands (agent-shell agent-shell-resume-session agent-shell-restore-all-sessions)
  :hook ((agent-shell-mode . olivetti-mode)
         (agent-shell-viewport-edit-mode . olivetti-mode)
         (agent-shell-viewport-view-mode . olivetti-mode))
  :custom
  (agent-shell-agent-configs '(agent-shell-openai-make-codex-config
                               agent-shell-opencode-make-agent-config))
  (agent-shell-display-action '((display-buffer-in-side-window)
                                (side . left)
                                (window-width . 0.35)
                                (window-parameters . ((no-delete-other-windows . t)
                                                      (no-other-window . t)))))
  (agent-shell-dot-subdir-function
   (lambda (subdir)
     (expand-file-name subdir
                       (locate-user-emacs-file
                        (concat "agent-shell/"
                                (secure-hash 'sha256 (agent-shell-cwd)))))))
  (agent-shell-session-restore-verbosity 'full))

;;; init.el ends here
