;; lisp/mail.el — mu4e (split from README.org)
(use-package mu4e
  :straight (:local-repo "/usr/share/emacs/site-lisp/mu4e"
           :type built-in)
  :ensure nil
  :init
  (my-launchers "m" 'mu4e)

  :config
  (defvar my-mu4e--mailing-lists-alist
    '((("/gmail/[Gmail]/All Mail" . "/gmail/[Gmail]/Trash")
       . ("mu-discuss@googlegroups.com"
          "jtmoulia@alum.mit.edu")))
    "List of mailing list addresses and folders where their messages are saved")

  ;; Configure Contexts
  (setq-default
   mu4e-contexts
   `(
     ,(make-mu4e-context
       :name "gmail"
       :enter-func
       (lambda ()
	 (mu4e-message
          (concat "Switching to context: gmail")))
       :match-func
       (lambda (msg)
	 (when msg
           (mu4e-message-contact-field-matches msg
                                               :to "jtmoulia@gmail.com")))
       :vars '((user-mail-address . "jtmoulia@gmail.com")
               (user-full-name . "Thomas Moulia")
               (mu4e-inbox-folder . "/gmail/INBOX")
               (mu4e-sent-folder . "/gmail/[Gmail]/Sent Mail")
               (mu4e-drafts-folder . "/gmail/[Gmail]/Drafts")
               (mu4e-trash-folder . "/gmail/[Gmail]/Trash")
               (mu4e-refile-folder . "/gmail/Archive")
               (mu4e-spam-folder . "/gmail/[Gmail]/Spam")
               (smtpmail-smtp-user . "jtmoulia@gmail.com")
               (smtpmail-default-smtp-server . "smtp.gmail.com")
               (smtpmail-smtp-server . "smtp.gmail.com")
               (smtpmail-stream-type . starttls)
               (smtpmail-smtp-service . 587)))

     ,(make-mu4e-context
       :name "pocketknife"
       :enter-func
       (lambda ()
	 (mu4e-message
          (concat "Switching to context: pocketknife")))
       :match-func
       (lambda (msg)
	 (when msg
           (mu4e-message-contact-field-matches
            msg :to "jtmoulia@pocketknife.io")))
       :vars '((user-mail-address . "jtmoulia@pocketknife.io")
               (user-full-name . "Thomas Moulia")
               (mu4e-inbox-folder . "/pocketknife/INBOX")
               (mu4e-sent-folder . "/pocketknife/INBOX.Sent Items")
               (mu4e-drafts-folder . "/pocketknife/INBOX.Drafts")
               (mu4e-refile-folder . "/pocketknife/Archive")
               (mu4e-spam-folder . "/pocketknife/Junk Mail")
               (smtpmail-smtp-user . "jtmoulia@pocketknife.io")
               (smtpmail-default-smtp-server . "mail.messagingengine.com")
               (smtpmail-smtp-server . "mail.messagingengine.com")
               (smtpmail-stream-type . ssl)
               (smtpmail-smtp-service . 465)))))


  (require 'mu4e-contrib)

  ;; Configure Vars
  (setq-default
   ;; top-level maildir, mbsync should be configured to save here
   mu4e-root-maildir     "~/.mail"
   mu4e-get-mail-command  "mbsync gmail"
   ;; required for mbsync
   mu4e-change-filenames-when-moving t
   mu4e-confirm-quit      nil
   mu4e-headers-skip-duplicates t
   mu4e-headers-include-related nil
   mu4e-update-interval   600
   mu4e-index-lazy-check  nil
   mu4e-use-fancy-chars   t

   mu4e-compose-dont-reply-to-self t
   mu4e-compose-complete-only-personal t
   mu4e-hide-index-messages t
   mu4e-html2text-command 'mu4e-shr2text
   ;; User info
   message-auto-save-directory (concat (file-name-as-directory mu4e-root-maildir)
                                       "drafts")
   send-mail-function 'smtpmail-send-it
   message-send-mail-function 'smtpmail-send-it
   smtpmail-stream-type 'ssl
   ;; TODO: fix password to ideally use 1pass
   smtpmail-auth-credentials (expand-file-name "~/.authinfo.gpg")
   ;; smtpmail-queue-mail t
   smtpmail-queue-dir  (expand-file-name "~/.mail/queue/cur"))

  (setq org-msg-signature "
Cheers,\\\\
-Thomas

#+begin_signature
---\\\\
Thomas Moulia\\\\
#+end_signature")

  ;; Helper functions for composing bookmarks from contexts
  (defun my-mu4e//mu4e-context (context-name)
    "Return the context in `mu4e-contexts' with name CONTEXT-NAME.

Raises an error if that context isn't present."
    (let* ((names (mapcar (lambda (context)
                            (cons (mu4e-context-name context) context))
                          mu4e-contexts))
           (context (cdr (assoc context-name names))))
      (if context
          context
	(error "no context with name: %s" context-name))))

  (defun my-mu4e//mu4e-context-get-var (context var)
    "For CONTEXT return VAR. Helper function for access."
    (cdr (assoc var (mu4e-context-vars context))))

  (defun my-mu4e//mu4e-context-var (context-name var)
    "Return the value of VAR for the context with name CONTEXT-NAME, searching
`mu4e-contexts'."
    (my-mu4e//mu4e-context-get-var
     (my-mu4e//mu4e-context context-name)
     var))

  (defun my-mu4e//mu4e-contexts-var (var)
    "Return a list of the value for VAR across `mu4e-contexts'. If VAR is
undefined for a context, it will be filtered out."
    (delq nil
          (mapcar (lambda (context)
                    (my-mu4e//mu4e-context-get-var context var))
                  mu4e-contexts)))

  (defun my-mu4e//mu4e-add-maildir-prefix (maildir)
    "Add maildir: prefix to MAILDIR for mu queries."
    (concat "maildir:\"" maildir "\""))

  (defun my-mu4e//flat-cat (&rest list)
    "Flatten and concatenate LIST."
    (apply 'concat (-flatten list)))

  (defun my-mu4e//flat-cat-pose (sep &rest list)
    "Unabashed helper function to interpose SEP padded with
spaces into LIST. Return the padded result."
    (my-mu4e//flat-cat
     (-interpose (concat " " sep " ") list)))

  (cl-defun my-mu4e//wrap-terms (terms &key (prefix "") (sep "AND"))
	  (apply 'my-mu4e//flat-cat-pose sep
		 (-map (lambda (term) (concat "(" prefix "\"" term "\"" ")")) terms)))

  (cl-defun my-mu4e//mu4e-query
	  (var &key (prefix "") (sep "AND"))
	  (my-mu4e//wrap-terms (my-mu4e//mu4e-contexts-var var) :prefix prefix :sep sep))

  (defun my-mu4e//bm-or (&rest list)
    (apply 'my-mu4e//flat-cat-pose "OR" list))

  (defun my-mu4e//bm-and (&rest list)
    (apply 'my-mu4e//flat-cat-pose "AND" list))

  (defun my-mu4e//bm-not (item)
    (concat "NOT " item))

  (defun my-mu4e//bm-wrap (item)
    (concat "(" item ")"))

  (defun my-mu4e//not-spam ()
    (my-mu4e//mu4e-query 'mu4e-spam-folder
			 :prefix "NOT maildir:"))

  (defun my-mu4e//not-trash ()
    (my-mu4e//wrap-terms
     '("/gmail/[Gmail].Trash" "/pocketknife/INBOX.Trash")
     :prefix "NOT maildir:"))

  (defun my-mu4e//inboxes ()
    (my-mu4e//bm-wrap
     (apply 'my-mu4e//bm-or
            (mapcar 'my-mu4e//mu4e-add-maildir-prefix
                    (my-mu4e//mu4e-contexts-var 'mu4e-inbox-folder)))))

  (defun my-mu4e//sent-folders ()
    (my-mu4e//bm-wrap
     (apply 'my-mu4e//bm-or
            (mapcar 'my-mu4e//mu4e-add-maildir-prefix
                    (my-mu4e//mu4e-contexts-var 'mu4e-sent-folder)))))

  ;; mu4e bookmarks -- this is the magic
  (setq mu4e-bookmarks
	`((,(my-mu4e//bm-and
             "flag:unread" "NOT flag:trashed" (my-mu4e//not-spam) (my-mu4e//not-trash))
           "Unread messages" ?u)
          (,(my-mu4e//bm-and
             "date:7d..now" "flag:unread" "NOT flag:trashed" (my-mu4e//not-spam) (my-mu4e//not-trash))
           "Unread messages from the last week" ?U)
          (,(my-mu4e//inboxes)
           "All inboxes", ?i)
          (,(my-mu4e//bm-and "date:7d..now" (my-mu4e//bm-or (my-mu4e//inboxes)))
           "All inbox messages from the last week", ?I)
          (,(my-mu4e//bm-and "date:today..now" (my-mu4e//not-spam))
           "Today's messages" ?t)
          (,(my-mu4e//bm-and "date:7d..now" (my-mu4e//not-spam) (my-mu4e//not-trash))
           "Last 7 days no trash or spam" ?w)
          ("date:7d..now"
           "Last 7 days" ?W)
          (,(my-mu4e//bm-and "mime:image/*" (my-mu4e//not-spam))
           "Messages with images" ?p)
          (,(my-mu4e//sent-folders)
           "Sent mail" ?s)
          (,(my-mu4e//bm-and "date:7d..now" (my-mu4e//sent-folders))
           "Sent mail from the last week" ?S)
          (,(my-mu4e//bm-and "flag:unread" "NOT flag:trashed" (my-mu4e//not-spam))
           "Unread spam" ?z)))

  ;; See single folder config: https://groups.google.com/forum/#!topic/mu-discuss/BpGtwVHMd2E
  (add-hook 'mu4e-mark-execute-pre-hook
            (lambda (mark msg)
              (cond
               ((equal mark 'refile) (mu4e-action-retag-message msg "-\\Inbox"))
               ((equal mark 'trash) (mu4e-action-retag-message msg "-\\Inbox,-\\Starred"))
               ((equal mark 'flag) (mu4e-action-retag-message msg "-\\Inbox,\\Starred"))
               ((equal mark 'unflag) (mu4e-action-retag-message msg "-\\Starred"))))))

(use-package mu4e-alert
  :custom
  (mu4e-alert-interesting-mail-query (my-mu4e//bm-and (my-mu4e//inboxes) "flag:unread"))
  (mu4e-alert-style 'libnotify)
  (mu4e-alert-email-notification-types '(subjects))

  :config
  (mu4e-alert-enable-notifications)
  (mu4e-alert-enable-mode-line-display))
