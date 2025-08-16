;; package archives
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

;; emacs
(setq switch-buffer-blacklist '("Help"
				"*Scratch*"
				"*Messages*"
				"buffer-selection"
				"*Completions*"
				"*Backtrace*"
				"*Dashboard*"
				"*inferior-lisp*"
				"*Async-native-compile-log*"
				"*slime-events*"
				"*slime-compilation"))

(add-hook 'find-file-hook 'view-mode)
(add-hook 'after-init-hook #'(lambda () (set-face-attribute 'default nil :height 80)))

(setq-default message-log-max nil)
(setq default-directory "~/")
(setq blink-cursor-mode nil)
(setq ring-bell-function 'ignore)
(setq make-backup-files nil)
(setq inhibit-splash-screen t)
(setq initial-scratch-message nil)
(setq initial-buffer-choice #'(lambda () (get-buffer-create "*dashboard*")))
(setq recentf-max-saved-items 50)
(setq initial-major-mode (quote fundamental-mode))
(setq register-preview-delay 0.5)
(setq show-paren-mode nil)
(setq kill-do-not-save-duplicates t)

(menu-bar-mode 0)
(tool-bar-mode 0)
(global-display-line-numbers-mode 0)
(set-scroll-bar-mode nil)
(set-cursor-color "#0a9dff")

(recentf-mode t)
(save-place-mode 1)
(savehist-mode 1)
(global-prettify-symbols-mode 1)

(customize-set-variable
 'display-buffer-base-action
 '((display-buffer-reuse-window display-buffer-same-window)))

(defun dream-next-list ()
  (interactive)
  (cond ((thing-at-point 'string)
	 (forward-word))

	((string= (string (following-char)) "(")
	 (forward-list))

	(t
	 (up-list))))

(defun dream-prev-list ()
  (interactive)
  (cond ((thing-at-point 'string)
	 (backward-word))

	((string= (string (preceding-char)) ")")
	 (backward-list))

	(t
	 (backward-up-list))))

(defun dream-quick-buffer ()
  (interactive)
  (let ((desired-buffer-name (read-string "dream buffer: ")))
    (cond ((not (get-buffer desired-buffer-name))
	   (with-current-buffer (get-buffer-create desired-buffer-name)
	     (emacs-lisp-mode)
	     (display-buffer desired-buffer-name)))

	  (t
	   (print "buffer name already exists")))))

(bind-key* "C-d" 'dream-prev-list)
(bind-key* "C-j" 'dream-next-list)

(bind-key* "M-," 'beginning-of-buffer)
(bind-key* "M-." 'end-of-buffer)

(bind-key* "M-d" 'backward-word)
(bind-key* "M-l" 'forward-word)

(bind-key* "M-o" 'window-swap-states)

(bind-key* "M-p" #'(lambda () (interactive) (forward-line -5)))
(bind-key* "M-n" #'(lambda () (interactive) (forward-line 5)))

(bind-keys* :prefix-map mm-prefix-map
	    :prefix "M-m"
	    ("f f" . find-file)
	    ("f r" . recentf-open-files)
	    ("f l" . dream-quick-buffer))

(bind-keys* :prefix-map cw-prefix-map
            :prefix "C-w"
	    ("C-q" . read-only-mode)
	    ("C-1" . delete-other-windows)
	    ("C-2" . split-window-below)
	    ("C-3" . split-window-right)
	    ("C-o" . other-window)
	    ("C-0" . delete-window)
	    ("C-n" . next-buffer)
	    ("C-p" . previous-buffer)
	    ("C-d" . kill-current-buffer)
	    ("C-=" . text-scale-increase)
	    ("C--" . text-scale-decrease)
	    ("C-k" . mark-whole-buffer)
	    ("C-u" . undo)
	    ("C-b" . bs-show))

(defun check-if-buffer-in-blacklist (buffer)
  (catch 'buff
    (dolist (element switch-buffer-blacklist)
      (when (string-match element (buffer-name buffer))
	(throw 'buff buffer)))))

(defun my-buffer-predicate (buffer)
  (if (check-if-buffer-in-blacklist buffer)
      nil
    t))

(modify-all-frames-parameters (list (cons 'buffer-predicate 'my-buffer-predicate)))

;; packages
(use-package slam-theme
  :load-path "themes"
  :config
  (load-theme 'slam t))

(use-package undo-tree
  :ensure t
  :init
  (global-undo-tree-mode)
  (setq undo-tree-auto-save-history nil))

(use-package swiper
  :ensure t
  :bind
  ("C-s" . swiper))

(use-package pulsar
  :ensure t
  :bind
  ("C-t" . pulsar-pulse-line))

(use-package rainbow-delimiters
  :ensure t
  :hook (lisp-mode emacs-lisp-mode))

(use-package all-the-icons-nerd-fonts
  :ensure t
  :init (set-face-attribute 'default nil :font "Hack Nerd Font Mono" :height 100))

(use-package dashboard
  :ensure t
  :init
  (dashboard-setup-startup-hook)
  (setq dashboard-banner-logo-title nil)
  (setq dashboard-startup-banner "~/.emacs.d/dream/emacs-akira.png")
  (setq dashboard-items nil)
  (setq dashboard-show-shortcuts nil)
  (setq dashboard-set-footer nil)
  (setq dashboard-center-content nil))

(use-package doom-modeline
  :ensure t
  :init
  (doom-modeline-mode 1)
  (setq doom-modeline-height 20)
  (setq doom-modeline-buffer-state-icon t)
  (setq doom-modeline-buffer-encoding nil)
  (set-face-attribute 'doom-modeline-buffer-file nil :foreground "#34676F")
  (set-face-attribute 'doom-modeline-warning nil :foreground "#953331")
  (set-face-attribute 'doom-modeline-buffer-modified nil :foreground "#34676F")
  (set-face-attribute 'mode-line nil :background "#010101" :foreground "#c6a57b")
  (set-face-attribute 'mode-line-inactive nil :background "#000000" :foreground "#c6a57b"))
