;;; init.el --- GNU Emacs configuration  -*- lexical-binding: t; -*-

(when (version< emacs-version "31.1")
  (error "This configuration requires Emacs 31.1 or later"))

;; Install Elpaca ( https://github.com/progfolio/elpaca )

(defvar elpaca-installer-version 0.12)
(defvar elpaca-directory (expand-file-name "elpaca/" user-emacs-directory))
(defvar elpaca-builds-directory (expand-file-name "builds/" elpaca-directory))
(defvar elpaca-sources-directory (expand-file-name "sources/" elpaca-directory))
(defvar elpaca-order '(elpaca :repo "https://github.com/progfolio/elpaca.git"
                              :ref nil :depth 1 :inherit ignore
                              :files (:defaults "elpaca-test.el" (:exclude "extensions"))
                              :build (:not elpaca-activate)))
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

;; Configure editing defaults and frame appearance.
(use-package emacs
  :ensure nil
  :custom
  (fill-column 80)
  (indent-tabs-mode nil)
  (make-backup-files nil)
  (inhibit-startup-screen t)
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

;; Apply per-project EditorConfig settings.
(use-package editorconfig
  :ensure nil
  :config
  (editorconfig-mode 1))

;; Preserve minibuffer history and file positions across sessions.
(use-package savehist
  :ensure nil
  :config
  (savehist-mode 1))

(use-package saveplace
  :ensure nil
  :config
  (save-place-mode 1))

;; Refresh unmodified buffers when their files change on disk.
(use-package autorevert
  :ensure nil
  :config
  (global-auto-revert-mode 1))

;; Configure the built-in parser and language client.
(use-package treesit
  :ensure nil
  :custom
  (treesit-language-source-alist '((bash "https://github.com/tree-sitter/tree-sitter-bash" "v0.25.1")))
  (treesit-auto-install-grammar 'always)
  (treesit-enabled-modes t))

(use-package eglot
  :ensure nil
  :hook ((bash-ts-mode . eglot-ensure))
  :custom
  (eglot-server-programs '((bash-ts-mode . ("npx" "--yes" "--package=bash-language-server@5.8.1" "bash-language-server" "start")))))

;; Run a terminal inside Emacs.
(use-package ghostel
  :ensure (:host github :repo "dakra/ghostel"
           :ref "bb3c15d122ff6349d4e5960afbfbe0f34c9adb51"
           :files (:defaults "etc" "src" "vendor" "build.zig" "build.zig.zon" "symbols.map"))
  :commands (ghostel)
  :custom
  (ghostel-module-directory (expand-file-name "ghostel/" user-emacs-directory)))

;; Interact with ACP-compatible coding agents.
(use-package agent-shell
  :ensure (:host github :repo "xenodium/agent-shell"
           :ref "3373f1b432bef5b2736f39880106b39ed62e902c")
  :commands (agent-shell agent-shell-resume-session agent-shell-restore-all-sessions)
  :custom
  (agent-shell-agent-configs '(agent-shell-openai-make-codex-config
                               agent-shell-opencode-make-agent-config))
  (agent-shell-dot-subdir-function
   (lambda (subdir)
     (expand-file-name subdir
                       (locate-user-emacs-file
                        (concat "agent-shell/"
                                (secure-hash 'sha256 (agent-shell-cwd)))))))
  (agent-shell-session-restore-verbosity 'full))

;;; init.el ends here
