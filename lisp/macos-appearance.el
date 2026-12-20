;;; macos-appearance.el --- Monitor macOS appearance -*- lexical-binding: t; -*-

;;; Commentary:
;; Poll macOS global preferences and notify listeners when appearance changes.

;;; Code:

(defvar macos-appearance-change-functions nil
  "Functions called with `light' or `dark' when the appearance changes.")

(defvar macos-appearance--current nil)
(defvar macos-appearance--timer nil)

(defun macos-appearance--read ()
  "Return the macOS appearance, or nil if preferences cannot be read."
  (when (eq system-type 'darwin)
    (condition-case nil
        (with-temp-buffer
          (when (zerop (call-process "defaults" nil t nil "read" "-g"))
            (goto-char (point-min))
            (if (re-search-forward "^[[:space:]]*AppleInterfaceStyle = Dark;" nil t)
                'dark
              'light)))
      (file-error nil))))

(defun macos-appearance--update ()
  "Notify listeners if the current appearance has changed."
  (when-let* ((appearance (macos-appearance--read)))
    (unless (eq appearance macos-appearance--current)
      (setq macos-appearance--current appearance)
      (run-hook-with-args 'macos-appearance-change-functions appearance))))

(define-minor-mode macos-appearance-mode
  "Monitor macOS appearance and run `macos-appearance-change-functions'."
  :global t
  (if macos-appearance-mode
      (when (eq system-type 'darwin)
        (macos-appearance--update)
        (unless (timerp macos-appearance--timer)
          (setq macos-appearance--timer
                (run-at-time 5 5 #'macos-appearance--update))))
    (when (timerp macos-appearance--timer)
      (cancel-timer macos-appearance--timer))
    (setq macos-appearance--timer nil
          macos-appearance--current nil)))

(provide 'macos-appearance)
;;; macos-appearance.el ends here
