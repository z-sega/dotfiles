;;; init-messages.el --- MESSAGES -*- lexical-binding: t; -*-
;;; Commentary:
;; Mail on the Mac is read with notmuch and sent with msmtp, as on the
;; old macOS config.  The notmuch Emacs package, the notmuch binary,
;; isync (mbsync) and msmtp all come from Nix, so no Homebrew paths.

;;; Code:
(use-package notmuch
  :defer t
  :custom
  (notmuch-search-oldest-first nil)
  (notmuch-show-logo nil)
  (notmuch-saved-searches
   '((:name "📥 [ayosemail@gmail] Inbox"
            :query "tag:gmail and tag:inbox"
            :key "g")
     (:name "📥 [mail@ayoonipe] Inbox"
            :query "tag:zoho and tag:inbox"
            :key "z")
     (:name "📤 [ayosemail@gmail] Sent"
            :query "tag:gmail and tag:sent"
            :key "s")
     (:name "📤 [mail@ayoonipe] Sent"
            :query "tag:zoho and tag:sent"
            :key "S")
     (:name "📦 All [ayosemail@gmail]"
            :query "tag:gmail"
            :key "G")
     (:name "📦 All [mail@ayoonipe]"
            :query "tag:zoho"
            :key "Z"))))

;;; Sending Messages
;;;
(setq send-mail-function 'sendmail-send-it
      message-send-mail-function 'sendmail-send-it
      sendmail-program (or (executable-find "msmtp") "msmtp")
      mail-specify-envelope-from t
      message-sendmail-envelope-from 'header
      mail-envelope-from 'header)

;;; Composer
;;;
(setq message-signature "Ayo Onipe"
      read-mail-command 'notmuch)

(provide 'init-messages)
;;; init-messages.el ends here
