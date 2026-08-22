;; lisp/completion.el — vertico/consult stack (split from README.org)
;; Loaded by init.el via (load "lisp/completion.el")
(use-package vertico
  :custom
  (vertico-count 20)
  (vertico-resize t)
  (vertico-cycle t)
  :general
  (general-imap
    :keymaps 'vertico-map
    "C-j" 'vertico-next
    "C-k" 'vertico-previous)
  :init
  (vertico-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles basic partial-completion))))
  (completion-category-defaults nil))

(use-package marginalia
  :init (marginalia-mode))

(use-package embark
  :defer t
  :init
  (setq prefix-help-command #'embark-prefix-help-command)
  :general
  (general-nmap
    :prefix my-global-leader-key
    "a" 'embark-act
    "A" 'embark-dwim))

(use-package embark-consult
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

(defun my-run-in-evil-insert-mode (func &rest args)
  "Run FUNC in Evil insert mode, with ARGS.
  Toggle insert mode only if necessary and restore state afterwards."
  (if (not (bound-and-true-p evil-local-mode))
      (apply func args)
      (let ((was-insert-mode (eq evil-state 'insert))
          (buffer (current-buffer)))
      (unless was-insert-mode
          (evil-insert-state))
      (unwind-protect
          (apply func args)
          (unless was-insert-mode
          (with-current-buffer buffer
              (evil-normal-state)))))))

(use-package consult
  :after (vertico)
  :custom
  (consult-narrow-key "<")
  (consult-preview-key "M-.")
  :config
  ;; eshell history via consult-history (replaces counsel-esh-history)
  (general-nmap
     :keymaps 'eshell-mode-map
     :prefix my-local-leader-key
     :which-key "eshell"
     "r" (lambda () (my-run-in-evil-insert-mode 'consult-history))
     "c" (lambda () (my-run-in-evil-insert-mode 'esh/clear))))

;; Legacy ivy retained as :tangle no fallback (remove after verification)
;; (use-package ivy ...)
;; (use-package counsel ...)
;; (use-package amx ...)

(use-package consult
  :after (projectile)
  :general
  (general-nmap
    :prefix my-global-leader-key
    :which-key "projectile"
    "SPC" 'projectile-find-file)

  (general-nmap
    :prefix (my-with-global-leader "p")
    :which-key "project"
    "p" 'projectile-switch-project
    "f" 'projectile-find-file
    "s" 'consult-ripgrep)

  (general-nmap
    :prefix (my-with-global-leader "s")
    :which-key "search"
    "p" 'consult-ripgrep))
