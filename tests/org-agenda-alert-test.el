;;; org-agenda-alert-test.el --- Tests for agenda notifications -*- lexical-binding: t; -*-

(require 'ert)
(require 'cl-lib)
(require 'org-agenda-alert)

(ert-deftest my/org-agenda-alert-valid-minutes ()
  (should (equal 0 (my/org-agenda-alert--minutes "0")))
  (should (equal 1500 (my/org-agenda-alert--minutes "1500")))
  (dolist (value '(nil "-1" "1.5" "" "abc"))
    (should-not (my/org-agenda-alert--minutes value))))

(ert-deftest my/org-agenda-alert-schedules-only-opted-in-future-events ()
  (let* ((file (make-temp-file "agenda-alert" nil ".org"))
         (org-agenda-files (list file))
         (now (encode-time 0 0 8 2 1 2030))
         (stamp "2030-01-03 Thu 12:00")
         (my/org-agenda-alert-timers nil)
         (my/org-agenda-alert-delivered (make-hash-table :test #'equal))
         scheduled)
    (unwind-protect
        (progn
          (with-temp-file file
            (insert (format "* TODO Notify\nSCHEDULED: <%s>\n:PROPERTIES:\n:APPT_WARNTIME: 1500\n:END:\n* TODO Silent\nSCHEDULED: <%s>\n* DONE Finished\nSCHEDULED: <%s>\n:PROPERTIES:\n:APPT_WARNTIME: 1500\n:END:\n" stamp stamp stamp)))
          (cl-letf (((symbol-function 'current-time) (lambda () now))
                    ((symbol-function 'calendar-current-date) (lambda () '(1 2 2030)))
                    ((symbol-function 'run-at-time)
                     (lambda (&rest args)
                       (when (eq (nth 2 args) #'my/org-agenda-alert--deliver)
                         (push args scheduled))
                       'fake-timer))
                    ((symbol-function 'cancel-timer) #'ignore))
            (my/org-agenda-alert-refresh)
            (should (= 1 (length scheduled)))
            (should (string-match-p "Notify" (car (last (car scheduled)))))
            (my/org-agenda-alert-refresh)
            (should (= 2 (length scheduled)))))
      (when-let* ((buffer (get-file-buffer file))) (kill-buffer buffer))
      (delete-file file))))

(ert-deftest my/org-agenda-alert-delivers-once-and-skips-late ()
  (let ((my/org-agenda-alert-delivered (make-hash-table :test #'equal))
        (now (current-time)) calls)
    (cl-letf (((symbol-function 'alert) (lambda (&rest args) (push args calls))))
      (my/org-agenda-alert--deliver 'one now "Hello")
      (my/org-agenda-alert--deliver 'one now "Hello")
      (my/org-agenda-alert--deliver 'late (time-subtract now (seconds-to-time 61)) "Late")
      (should (= 1 (length calls)))
      (should (equal (car (car calls)) "Hello"))
      (should (eq (plist-get (cdr (car calls)) :category) 'org-agenda)))))

(ert-deftest my/org-agenda-alert-releases-only-new-agenda-buffers ()
  (let* ((new-file (make-temp-file "agenda-new" nil ".org"))
         (open-file (make-temp-file "agenda-open" nil ".org"))
         (org-agenda-files (list new-file open-file))
         (my/org-agenda-alert-timers nil)
         (my/org-agenda-alert-delivered (make-hash-table :test #'equal))
         (open-buffer (find-file-noselect open-file)))
    (unwind-protect
        (progn
          (my/org-agenda-alert-refresh)
          (should-not (get-file-buffer new-file))
          (should (eq open-buffer (get-file-buffer open-file))))
      (when-let* ((buffer (get-file-buffer new-file))) (kill-buffer buffer))
      (when (buffer-live-p open-buffer) (kill-buffer open-buffer))
      (delete-file new-file)
      (delete-file open-file))))

;;; org-agenda-alert-test.el ends here
