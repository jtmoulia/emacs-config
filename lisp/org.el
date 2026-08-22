;; lisp/org.el — org keybindings (split from README.org)
(defun my-setup-org-keybindings ()
  (evil-set-initial-state 'org-agenda-mode 'normal)

  ;; global keybindings
  (general-nmap
    :prefix (my-with-global-leader "o")
    :which-key "open"
    "l" 'org-store-link)

  ;; org mode top-level bindings
  (general-nmap
    :keymaps 'org-mode-map
    ;; keep default TAB behavior, even in normal mode
    "TAB" 'org-cycle
    "< <" 'org-shiftmetaleft
    "> >" 'org-shiftmetaright
    "C-S-l" 'org-shiftmetaright
    "C-S-h" 'org-shiftmetaleft
    "S-l" 'org-shiftright
    "S-h" 'org-shiftleft
    "M-l" 'org-metaright
    "M-h" 'org-metaleft)

  ;; org mode top-level bindings
  (general-imap
    :keymaps 'org-mode-map
    ;; keep default TAB behavior, even in normal mode
    "M-l" 'org-metaright
    "M-h" 'org-metaleft
    "M-RET" 'org-meta-return)

  ;; org mode leader bindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix my-local-leader-key
    :which-key "org"
    "A" 'org-archive-subtree
    "C" 'org-ctrl-c-ctrl-c)

  (defun my-org-toggle-checkbox-with-prefix ()
    "Toggle checkbox with universal argument."
    (interactive)
    (let ((current-prefix-arg '(4)))
      (call-interactively 'org-toggle-checkbox)))

  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "c")
    :which-key "checkbox"
    "c" 'org-ctrl-c-ctrl-c
    "x" 'org-toggle-checkbox
    "X" 'my-org-toggle-checkbox-with-prefix)

  ;; org source block bindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "e")
    :which-key "edit/export"
    "e" 'org-edit-special
    "t" 'org-babel-tangle
    "b" 'org-babel-execute-buffer
    ;; org export (ox) keybindings
    "E" 'org-export-dispatch)

  ;; org edit soure mode top-level bindings
  (general-nmap
    :keymaps 'org-src-mode-map
    :prefix my-local-leader-key
    :which-key "org-src"
    "c" 'org-edit-src-abort)

  ;; org edit soure mode bindings
  (general-nmap
    :keymaps 'org-src-mode-map
    :prefix (my-with-local-leader "e")
    :which-key "edit"
    "e" 'org-edit-src-exit
    "k" 'org-edit-src-abort)

  ;; org scheduling keybindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "d")
    :which-key "date"
    "s" 'org-schedule)

  ;; org property keybindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "x")
    :which-key "property"
    "p" 'org-set-property)

  ;; org todo keybindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "t")
    :which-key "todo"
    "T" 'org-todo
    "t" 'my-org-todo-todo
    "d" 'my-org-todo-done
    "w" 'my-org-todo-wait
    "s" 'my-org-todo-start
    "k" 'my-org-todo-kill)

  ;; org "add" keybindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "a")
    :which-key "add"
    "n" 'org-add-note
    "t" 'org-timestamp)

  ;; org priority keybindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "p")
    :which-key "priority"
    "p" 'org-priority
    "j" 'org-priority-up
    "k" 'org-priority-down)

  ;; org header keybindings
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "h")
    :which-key "heading"
    "s" 'consult-org-heading
    "<" 'org-promote-subtree
    ">" 'org-demote-subtree)

  ;; org links
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "l")
    :which-key "link"
    "l" 'org-insert-link
    "n" 'org-next-link
    "p" 'org-prev-link
    "o" 'org-open-at-point)

  (general-vmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "l")
    :which-key "link"
    "l" 'org-insert-link)

  ;; org search
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "s")
    :which-key "search"
    "h" 'consult-org-heading)

  ;; org fragment previews
  (general-nmap
    :keymaps 'org-mode-map
    :prefix (my-with-local-leader "P")
    :which-key "preview"
    "l" 'org-latex-preview
    "i" 'org-toggle-inline-images)

  ;; org-agenda keybindings
  (general-nmap
    :keymaps 'org-agenda-mode-map
    "RET" 'org-agenda-goto
    "q" 'org-agenda-exit
    "j" 'org-agenda-next-line
    "k" 'org-agenda-previous-line
    "g j" 'org-agenda-next-item
    "g k" 'org-agenda-previous-item
    "g r" 'org-agenda-redo
    "g H" 'evil-window-top
    "g M" 'evil-window-middle
    "g L" 'evil-window-bottom
    ", A" 'org-agenda-archive)

  (general-nmap
    :keymaps 'org-agenda-mode-map
    :prefix (my-with-local-leader "d")
    :which-key "date"
    "s" 'org-agenda-schedule)

  ;; org priority keybindings
  (general-nmap
    :keymaps 'org-agenda-mode-map
    :prefix (my-with-local-leader "p")
    :which-key "priority"
    "p" 'org-agenda-priority
    "j" 'org-agenda-priority-up
    "k" 'org-agenda-priority-down)

  ;; org todo keybindings
  (general-nmap
    :keymaps 'org-agenda-mode-map
    :prefix (my-with-local-leader "t")
    :which-key "todo"
    "T" 'org-agenda-todo
    "t" 'my-org-agenda-todo-todo
    "d" 'my-org-agenda-todo-done
    "w" 'my-org-agenda-todo-wait
    "s" 'my-org-agenda-todo-start
    "k" 'my-org-agenda-todo-kill)

  (my-launchers "a" 'org-agenda-execute))

(use-package org
  :straight nil
  :hook ((org-mode . org-indent-mode)
	 (org-mode . flyspell-mode)
	 (org-mode . visual-line-mode)
	 ;; I'm a variable-pitch enjoyer,
	 ;; but it doesn't play well with org-indent-mode
	 ;; (org-mode . variable-pitch-mode)
	 )

  :custom
  (org-directory (expand-file-name "org" my-sync-dir))
  (org-agenda-files (list (expand-file-name "agenda" org-directory)))
  (org-agenda-skip-deadline-prewarning-if-scheduled t)
  (org-todo-keywords
   '((sequence
      "TODO(t)"	       ; A task that needs doing & is ready to do
      "PROJ(p)"	       ; A project, which usually contains other tasks
      "LOOP(r)"	       ; A recurring task
      "STRT(s)"	       ; A task that is in progress
      "WAIT(w)"	       ; Something external is holding up this task
      "HOLD(h)"	       ; This task is paused/on hold because of me
      "IDEA(i)"	       ; An unconfirmed and unapproved task or notion
      "|"
      "DONE(d)"				; Task successfully completed
      "KILL(k)") ; Task was cancelled, aborted, or is no longer applicable
     (sequence
      "[ ](T)"			     ; A task that needs doing
      "[-](S)"			     ; Task is in progress
      "[?](W)"			     ; Task is being held up or paused
      "|"
      "[X](D)")				; Task was completed
     (sequence
      "|"
      "OKAY(o)"
      "YES(y)"
      "NO(n)")))
  (org-todo-keyword-faces
   `(("TODO" . (:foreground "#ff79c6" :weight bold)) ; Pink
     ("PROJ" . (:foreground "#8be9fd" :weight bold)) ; Cyan
     ("LOOP" . (:foreground "#50fa7b" :weight bold)) ; Green
     ("STRT" . (:foreground "#f1fa8c" :weight bold)) ; Yellow
     ("WAIT" . (:foreground "#ffb86c" :weight bold)) ; Orange
     ("HOLD" . (:foreground "#bd93f9" :weight bold)) ; Purple
     ("IDEA" . (:foreground "#ff5555" :weight bold)) ; Red
     ("DONE" . (:foreground "#50fa7b" :weight normal)) ; Green (normal)
     ("KILL" . (:foreground "#ff5555" :weight normal))))
  (org-confirm-babel-evaluate nil)

  :config
  ;; for interval-width and org-indent
  ;; (set-face-attribute 'org-block nil :inherit 'fixed-pitch)
  ;; (set-face-attribute 'org-table nil :inherit 'fixed-pitch)
  ;; (set-face-attribute 'org-code nil :inherit 'fixed-pitch)
  ;; ;; Causing an error, perhaps because org indent mode isn't loaded?
  ;; (with-eval-after-load 'org-indent
  ;;   (set-face-attribute 'org-indent nil :inherit '(org-hide fixed-pitch)))

  (setq my//org-capture-my-todo-file "agenda/mine.org")
  (setq my//org-capture-regard-todo-file "agenda/ht.org")
  (setq my//org-capture-bookmark-file (f-join org-directory "agenda/bookmarks.org"))
  (setq my//org-log-file "~/src/hoglog/content-org/journal.org")

  (setq
   org-capture-templates
   `(("t" "capture todo item")
     ("r" "regard capture")
     ("b" "bookmarks")
     ("l" "log")
     ("tm" "capture my todo item" entry
      (file+headline
       ,(expand-file-name my//org-capture-my-todo-file org-directory)
       "Inbox")
      "* TODO %?\n%i\n%a" :prepend t)
     ("bb" "capture bookmark" entry
      (file+headline my//org-capture-bookmark-file "Inbox")
      "* %?\n:PROPERTIES:\n:CREATED: %U\n:URL: %a\n:END:\n\n" :prepend t)
     ("ll" "capture log" entry
      (file+headline my//org-log-file "Log")
      "* %(format-time-string \"%B %-dth, '%y\"): %?
SCHEDULED: %T
:PROPERTIES:\n:EXPORT_FILE_NAME: %(format-time-string \"%Y-%m-%d\")\n:END:\n\n"
      :prepend t)))

  (defun my-org-copy-link ()
    "Insert the org link under the cursor into the kill ring."
    (interactive)
    (let ((object (org-element-context)))
      (when (eq (car object) 'link)
	(kill-new (org-element-property :raw-link object)))))

  (defun my-org-eww-link ()
    "Open the org link under the cursor in eww."
    (interactive)
    (let ((object (org-element-context)))
      (when (eq (car object) 'link)
	(eww (org-element-property :raw-link object)))))

  (defun my-org-todo-done ()
    "Set the current subtree todo status to DONE"
    (interactive)
    (org-todo "DONE"))

  (defun my-org-todo-start ()
    "Set the current subtree todo status to STRT"
    (interactive)
    (org-todo "STRT"))

  (defun my-org-todo-wait ()
    "Set the current subtree todo status to WAIT"
    (interactive)
    (org-todo "WAIT"))

  (defun my-org-todo-todo ()
    "Set the current subtree todo status to TODO"
    (interactive)
    (org-todo "TODO"))

  (defun my-org-todo-kill ()
    "Set the current subtree todo status to KILL"
    (interactive)
    (org-todo "KILL"))

  (defun my-org-agenda-todo-done ()
    "Set the current subtree todo status to DONE"
    (interactive)
    (org-agenda-todo "DONE"))

  (defun my-org-agenda-todo-start ()
    "Set the current subtree todo status to STRT"
    (interactive)
    (org-agenda-todo "STRT"))

  (defun my-org-agenda-todo-wait ()
    "Set the current subtree todo status to WAIT"
    (interactive)
    (org-agenda-todo "WAIT"))

  (defun my-org-agenda-todo-todo ()
    "Set the current subtree todo status to TODO"
    (interactive)
    (org-agenda-todo "TODO"))

  (defun my-org-agenda-todo-kill ()
    "Set the current subtree todo status to KILL"
    (interactive)
    (org-agenda-todo "KILL"))

  ;; org-babel config
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((python . t)
     (latex . t)))

  (my-setup-org-keybindings))
