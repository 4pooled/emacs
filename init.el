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

(defun quick-buffer ()
  (interactive)
  (let ((desired-buffer-name (read-string "dream buffer: ")))
    (cond ((not (get-buffer desired-buffer-name))
	   (with-current-buffer (get-buffer-create desired-buffer-name)
	     (emacs-lisp-mode)
	     (display-buffer desired-buffer-name)))

	  (t
	   (print "buffer name already exists")))))

(bind-key* "M-," 'beginning-of-buffer)
(bind-key* "M-." 'end-of-buffer)

(bind-key* "M-d" 'backward-word)
(bind-key* "M-l" 'forward-word)

(bind-key* "M-o" 'window-swap-states)

(bind-key* "M-p" #'(lambda () (interactive) (forward-line -5)))
(bind-key* "M-n" #'(lambda () (interactive) (forward-line 5)))
(bind-key* "C-M-w" 'kill-region)

(bind-keys* :prefix-map mm-prefix-map
	    :prefix "M-m"
	    ("f f" . find-file)
	    ("f r" . recentf-open-files)
	    ("f l" . quick-buffer)
	    ("f e" . (lambda () (interactive) (find-file user-init-file))))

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

;; my packages
(use-package slam-theme
  :load-path "themes"
  :config
  (load-theme 'slam t))

(use-package krab
  :load-path "armory"

  :bind*
  ("C-d" . krab-backward)
  ("C-j" . krab-forward))

;; ("~/" . ("\\.tsx?$" ("node_modules" ".next" ".git")))
(use-package thrasher
  :load-path "armory"
  :init
  (setq thrasher-projects '())

  :config
  (require 'ivy)
  (define-key ivy-minibuffer-map (kbd "C-;") #'thrasher-next-ivy)

  :bind*
  ("C-w C-l" . thrasher-go))

(use-package gibs-parser
  :load-path "armory/gibs")

(use-package gibs-satan
  :load-path "armory/gibs"
  :after (gibs-parser))

(use-package gibs-mode
  :load-path "armory/gibs"
  :init
  (setq godot-path "~/godot/Godot_v4.5-stable_linux.x86_64")

  :after
  (gibs-parser gibs-satan comint))

;; packages
(use-package typescript-mode
  :ensure t)

(use-package undo-tree
  :ensure t
  :init
  (setq undo-tree-auto-save-history nil)

  :config
  (global-undo-tree-mode))

(use-package swiper
  :ensure t
  :bind
  ("C-s" . swiper))

(use-package pulsar
  :ensure t
  :bind*
  ("C-t" . pulsar-pulse-line))

(use-package rainbow-delimiters
  :ensure t
  :hook
  (lisp-mode emacs-lisp-mode))

(use-package all-the-icons-nerd-fonts
  :ensure t
  :init
  (set-face-attribute 'default nil :font "Hack Nerd Font Mono" :height 100))

(use-package dashboard
  :ensure t
  :init
  (dashboard-setup-startup-hook)
  (setq dashboard-banner-logo-title nil)
  (setq dashboard-startup-banner "~/.emacs.d/dream/emacs-akira.png22")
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

(use-package typescript-mode
  :ensure t)

(use-package tide
  :ensure t
  :hook ((tsx-ts-mode . my-tide-setup)
         (js-mode . my-tide-setup))
  :config
  (defun my-tide-setup ()
    (tide-setup)

    ;; Disable unwanted stuff
    (when (fboundp 'company-mode)
      (company-mode -1))
    (when (fboundp 'flycheck-mode)
      (flycheck-mode -1))

    ;; (setq tide-xref-backend 'tide-xref)

    (setq tide-hl-identifier-mode nil)
    (setq tide-completion-enable-autoimport nil))

  ;; Custom keybindings (only when tide is active)
  :bind (:map tide-mode-map
	      ("M-." . nil)
              ("M-," . nil)
              ("C-w C-j" . tide-jump-to-definition)
              ("M-u" . tide-jump-back)))

(use-package treesit
  :mode (("\\.tsx\\'" . tsx-ts-mode)
         ("\\.js\\'"  . typescript-ts-mode)
         ("\\.mjs\\'" . typescript-ts-mode)
         ("\\.mts\\'" . typescript-ts-mode)
         ("\\.cjs\\'" . typescript-ts-mode)
         ("\\.ts\\'"  . typescript-ts-mode)
         ("\\.jsx\\'" . tsx-ts-mode)
         ("\\.json\\'" .  json-ts-mode)
         ("\\.Dockerfile\\'" . dockerfile-ts-mode)
         ("\\.prisma\\'" . prisma-ts-mode)
         ;; More modes defined here...
         )
  :preface
  (defun os/setup-install-grammars ()
    "Install Tree-sitter grammars if they are absent."
    (interactive)
    (dolist (grammar
             '((css . ("https://github.com/tree-sitter/tree-sitter-css" "v0.20.0"))
               (bash "https://github.com/tree-sitter/tree-sitter-bash")
               (html . ("https://github.com/tree-sitter/tree-sitter-html" "v0.20.1"))
               (javascript . ("https://github.com/tree-sitter/tree-sitter-javascript" "v0.21.2" "src"))
               (json . ("https://github.com/tree-sitter/tree-sitter-json" "v0.20.2"))
               (python . ("https://github.com/tree-sitter/tree-sitter-python" "v0.20.4"))
               (go "https://github.com/tree-sitter/tree-sitter-go" "v0.20.0")
               (markdown "https://github.com/ikatyang/tree-sitter-markdown")
               (make "https://github.com/alemuller/tree-sitter-make")
               (elisp "https://github.com/Wilfred/tree-sitter-elisp")
               (cmake "https://github.com/uyha/tree-sitter-cmake")
               (c "https://github.com/tree-sitter/tree-sitter-c")
               (cpp "https://github.com/tree-sitter/tree-sitter-cpp")
               (toml "https://github.com/tree-sitter/tree-sitter-toml")
               (tsx . ("https://github.com/tree-sitter/tree-sitter-typescript" "v0.20.3" "tsx/src"))
               (typescript . ("https://github.com/tree-sitter/tree-sitter-typescript" "v0.20.3" "typescript/src"))
               (yaml . ("https://github.com/ikatyang/tree-sitter-yaml" "v0.5.0"))
               (prisma "https://github.com/victorhqc/tree-sitter-prisma")))
      (add-to-list 'treesit-language-source-alist grammar)
      ;; Only install `grammar' if we don't already have it
      ;; installed. However, if you want to *update* a grammar then
      ;; this obviously prevents that from happening.
      (unless (treesit-language-available-p (car grammar))
        (treesit-install-language-grammar (car grammar)))))

  :config
  (os/setup-install-grammars))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
