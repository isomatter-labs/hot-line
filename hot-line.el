;;; hot-line.el --- Flash the modeline on bell  -*- lexical-binding: t; -*-
;;
;; Author: M Cooper Healy
;; URL: https://github.com/isomatter-labs/hot-line
;; Version: 0.1.0
;; Package-Requires: ((emacs "27.1"))
;;
;;; Commentary:
;; Replaces the default bell with a brief color flash on the modeline.
;;
;;; Code:

(defgroup hot-line nil
  "Flash the modeline on bell."
  :group 'modeline)

(defcustom hot-line-color "#ef8e49"
  "Color to flash the modeline on bell."
  :type 'color
  :group 'hot-line)

(defcustom hot-line-duration 0.1
  "Duration in seconds for the flash."
  :type 'number
  :group 'hot-line)

(defvar hot-line--prev-ring-bell-function nil
  "Previous value of `ring-bell-function' before enabling `hot-line-mode'.")

(defvar hot-line--prev-visible-bell nil
  "Previous value of `visible-bell' before enabling `hot-line-mode'.")

(defun hot-line--flash ()
  "Flash the modeline with `hot-line-color'."
  (let ((orig-bg (face-background 'mode-line-active)))
    (set-face-background 'mode-line-active hot-line-color)
    (run-with-idle-timer hot-line-duration nil
                         (lambda (bg) (set-face-background 'mode-line-active bg))
                         orig-bg)))

;;;###autoload
(define-minor-mode hot-line-mode
  "Flash the modeline instead of ringing the bell."
  :global t
  :group 'hot-line
  (if hot-line-mode
      (progn
        (setq hot-line--prev-ring-bell-function ring-bell-function)
        (setq hot-line--prev-visible-bell visible-bell)
        (setq visible-bell t)
        (setq ring-bell-function #'hot-line--flash))
    (setq ring-bell-function hot-line--prev-ring-bell-function)
    (setq visible-bell hot-line--prev-visible-bell)))

(provide 'hot-line)
;;; hot-line.el ends here
