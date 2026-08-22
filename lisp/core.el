;; lisp/core.el — early definitions (split from README.org)
;; NOTE: `org/` is expected to exist under this dir.
(defvar my-sync-dir (expand-file-name "~/Sync")
  "The path to my synchronized directories.")

(dolist (path '("~/.local/bin"
                "~/bin"))
  (add-to-list 'load-path (expand-file-name path)))

(setq gc-cons-threshold (* 1024 1024 100)) ; 100 MiB

;; Restore to 8MiB after startup to avoid steady-state pauses
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 8 1024 1024)))) ; 8 MiB

;; Optional: use gcmh for adaptive tuning (uncomment if installed)
;; (use-package gcmh
;;   :config (gcmh-mode 1))

;; bootstrap the pkg manager
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; Fetch use-package from straight
(straight-use-package 'use-package)
;; Configure use-package to install pkgs using straight
(setq straight-use-package-by-default t)

(use-package a)
;; file manipulation
(use-package f)
;; string manipulation
(use-package s)
;; other helpers
(use-package dash)
;; memoization
(use-package memoize)
