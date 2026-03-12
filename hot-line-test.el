;;; hot-line-test.el --- Tests for hot-line  -*- lexical-binding: t; -*-
;;
;;; Code:

(require 'ert)
(require 'hot-line)

(ert-deftest hot-line-mode-installs-bell-function ()
  "Enabling the mode should set `ring-bell-function'."
  (unwind-protect
      (progn
        (hot-line-mode 1)
        (should (eq ring-bell-function #'hot-line--flash)))
    (hot-line-mode -1)))

(ert-deftest hot-line-mode-uninstalls-bell-function ()
  "Disabling the mode should restore previous `ring-bell-function'."
  (let ((prev ring-bell-function))
    (hot-line-mode 1)
    (hot-line-mode -1)
    (should (eq ring-bell-function prev))))

(ert-deftest hot-line-mode-sets-visible-bell ()
  "Enabling the mode should set `visible-bell' to t."
  (let ((prev visible-bell))
    (unwind-protect
        (progn
          (hot-line-mode 1)
          (should (eq visible-bell t)))
      (hot-line-mode -1))))

(ert-deftest hot-line-mode-restores-visible-bell ()
  "Disabling the mode should restore previous `visible-bell'."
  (let ((prev visible-bell))
    (hot-line-mode 1)
    (hot-line-mode -1)
    (should (eq visible-bell prev))))

(ert-deftest hot-line-flash-changes-background ()
  "Flashing should set the modeline to `hot-line-color'."
  (let ((orig-bg (face-background 'mode-line-active)))
    (unwind-protect
        (progn
          (hot-line-mode 1)
          (hot-line--flash)
          (should (equal (face-background 'mode-line-active) hot-line-color)))
      (progn
        (set-face-background 'mode-line-active orig-bg)
        (hot-line-mode -1)))))

(ert-deftest hot-line-respects-custom-color ()
  "Flash should use the configured color."
  (let ((hot-line-color "#ff0000")
        (orig-bg (face-background 'mode-line-active)))
    (unwind-protect
        (progn
          (hot-line-mode 1)
          (hot-line--flash)
          (should (equal (face-background 'mode-line-active) "#ff0000")))
      (progn
        (set-face-background 'mode-line-active orig-bg)
        (hot-line-mode -1)))))

(ert-deftest hot-line-custom-variables-exist ()
  "Customization variables should be defined."
  (should (custom-variable-p 'hot-line-color))
  (should (custom-variable-p 'hot-line-duration)))

(provide 'hot-line-test)
;;; hot-line-test.el ends here
