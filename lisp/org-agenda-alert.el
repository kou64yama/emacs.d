;;; org-agenda-alert.el --- OS notifications for Org appointments -*- lexical-binding: t; -*-

(require 'org)
(require 'org-agenda)
(require 'calendar)

(defvar my/org-agenda-alert-timers nil)
(defvar my/org-agenda-alert-refresh-timer nil)
(defvar my/org-agenda-alert-delivered (make-hash-table :test #'equal))

(defun my/org-agenda-alert--minutes (value)
  "Parse VALUE as nonnegative whole minutes, or return nil."
  (when (and (stringp value) (string-match-p "\\`[0-9]+\\'" value))
    (string-to-number value)))

(defun my/org-agenda-alert--max-warning (files)
  "Return the largest valid warning time in FILES."
  (let ((maximum 0))
    (dolist (file files)
      (when (file-readable-p file)
        (with-current-buffer (find-file-noselect file)
          (org-with-wide-buffer
           (org-map-entries
            (lambda ()
              (let* ((value (org-entry-get nil "APPT_WARNTIME" 'selective))
                     (minutes (my/org-agenda-alert--minutes value)))
                (cond (minutes (setq maximum (max maximum minutes)))
                      (value (display-warning 'org-agenda-alert
                                              (format "Invalid APPT_WARNTIME: %s" value))))))
            nil 'file)))))
    maximum))

(defun my/org-agenda-alert--deliver (key time message)
  "Send MESSAGE for KEY at TIME once, unless the notification was missed."
  (unless (or (gethash key my/org-agenda-alert-delivered)
              (>= (float-time (time-subtract (current-time) time)) 60))
    (puthash key t my/org-agenda-alert-delivered)
    (condition-case err
        (alert message :title "Org Agenda" :category 'org-agenda :style 'osx-notifier)
      (error (display-warning 'org-agenda-alert (error-message-string err))))))

(defun my/org-agenda-alert-refresh ()
  "Rebuild timers for upcoming Org agenda notifications."
  (interactive)
  (mapc #'cancel-timer my/org-agenda-alert-timers)
  (setq my/org-agenda-alert-timers nil)
  (let* ((files (org-agenda-files t))
         (max-minutes (my/org-agenda-alert--max-warning files))
         (today (calendar-absolute-from-gregorian (calendar-current-date)))
         (days (+ 2 (/ max-minutes 1440)))
         (now (current-time))
         (seen (make-hash-table :test #'equal))
         (org-deadline-warning-days 0)
         (org-agenda-skip-scheduled-if-done t)
         (org-agenda-skip-deadline-if-done t)
         (org-agenda-skip-timestamp-if-done t)
         (org-agenda-new-buffers nil))
    (clrhash my/org-agenda-alert-delivered)
    (dotimes (offset days)
      (let* ((date (calendar-gregorian-from-absolute (+ today offset)))
             (month (nth 0 date)) (day (nth 1 date)) (year (nth 2 date)))
        (dolist (file files)
          (when (file-readable-p file)
            (dolist (entry (org-agenda-get-day-entries file date :deadline* :scheduled* :timestamp))
              (let* ((minutes (my/org-agenda-alert--minutes (get-text-property 1 'warntime entry)))
                     (tod (get-text-property 1 'time-of-day entry))
                     (marker (get-text-property 1 'org-hd-marker entry))
                     (state (get-text-property 1 'todo-state entry))
                     (event-date (get-text-property 1 'ts-date entry)))
                (when (and minutes tod marker
                           (or (null event-date) (= event-date (+ today offset)))
                           (not (member state org-done-keywords)))
                  (let* ((event-time (encode-time 0 (% tod 100) (/ tod 100) day month year))
                         (notify-time (time-subtract event-time (seconds-to-time (* 60 minutes))))
                         (key (list (buffer-file-name (marker-buffer marker))
                                    (marker-position marker) (float-time event-time)))
                         (message (substring-no-properties (or (get-text-property 1 'txt entry) entry))))
                    (when (and (time-less-p now notify-time) (not (gethash key seen)))
                      (puthash key t seen)
                      (push (run-at-time notify-time nil #'my/org-agenda-alert--deliver
                                         key notify-time message)
                            my/org-agenda-alert-timers))))))))))
    (org-release-buffers org-agenda-new-buffers)))

(defun my/org-agenda-alert--after-save ()
  "Refresh alerts after saving an agenda file."
  (when (and buffer-file-name
             (member (file-truename buffer-file-name)
                     (mapcar #'file-truename (org-agenda-files t))))
    (my/org-agenda-alert-refresh)))

(defun my/org-agenda-alert-start ()
  "Start and maintain Org agenda notifications."
  (add-hook 'after-save-hook #'my/org-agenda-alert--after-save)
  (when (timerp my/org-agenda-alert-refresh-timer)
    (cancel-timer my/org-agenda-alert-refresh-timer))
  (setq my/org-agenda-alert-refresh-timer
        (run-at-time 3600 3600 #'my/org-agenda-alert-refresh))
  (my/org-agenda-alert-refresh))

(provide 'org-agenda-alert)
;;; org-agenda-alert.el ends here
