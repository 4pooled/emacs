(deftheme slam "Slam color theme")

(defgroup slam nil
  "Slam theme customization variables."
  :group 'faces)

(defcustom slam-diff-hl-inverse nil
  "Inverse diff-hl faces."
  :type 'boolean
  :group 'slam)

(defcustom slam-keywords-nobold nil
  "Do not use bold for keywords."
  :type 'boolean
  :group 'slam)

;; colors #151515 #c6a57b #953331 #8D4A48 #546A29 #7E9960 #909737 #9CA554 #385E6B #5C737C #7F355E #95618B #34676F #5D858A #dddddd #101010 #404040

(let* ((slam-fg "#c6a57b")
       (slam-bg "#151515")
       (slam-def "#953331")
       (slam-func "#5D858A")
       (slam-str "#9CA554")
       (slam-type "#34676F")
       (slam-comment "#95618B")
       (slam-white "#dddddd")
       (slam-black "#101010")
       (slam-lines "#c6a57b")
       (brightgravel "#d9cec3")

       (gravel "#857f78")

       (deepgravel "#45413b")
       (deepergravel "#35322d")
       (darkgravel "#242321")
       (blackestgravel "#141413")
       (dalespale "#fade3e")


       (saltwater "#8cffba")
       (tardis "#0a9dff")

       (lime "#aeee00")
       (toffee "#b88853")
       (coffee "#d2691e")
       (darkroast "#88633f")
       (bg slam-bg)
       (hl-line darkgravel))

  (custom-theme-set-variables
   'slam
   `(notmuch-search-line-faces
     '(("unread" :foreground ,lime)
       ("flagged" :foreground ,tardis)
       ("deleted" :foreground ,slam-def :bold t))))

  (custom-theme-set-faces
   'slam

   ;; font lock
   `(default ((t (:inherit nil :foreground ,slam-fg :background ,bg))))
   `(font-lock-builtin-face ((t (:foreground ,slam-fg))))
   `(font-lock-comment-face ((t (:foreground ,slam-comment))))
   `(font-lock-comment-delimiter-face ((t (:foreground ,slam-comment))))
   `(font-lock-constant-face ((t (:foreground ,toffee))))
   `(font-lock-doc-face ((t (:foreground ,slam-str))))
   `(font-lock-function-name-face ((t (:foreground ,slam-func))))
   `(font-lock-variable-name-face ((t (:foreground ,slam-func))))
   `(font-lock-keyword-face ((t (:foreground ,slam-def ,@(when (not slam-keywords-nobold) `(:weight bold))))))
   `(font-lock-preprocessor-face ((t (:foreground ,lime))))
   `(font-lock-string-face ((t (:foreground ,slam-str))))
   `(font-lock-type-face ((t (:foreground ,slam-type))))
   `(font-lock-warning-face ((t (:foreground ,slam-type :weight bold))))
   `(shadow ((t (:foreground ,slam-lines))))
   `(success ((t (:foreground ,lime))))
   `(error ((t (:foreground ,slam-type :weight bold))))
   `(warning ((t (:foreground ,slam-func))))

   ;; ui
   `(cursor ((t (:background ,tardis))))
   `(region ((t (:foreground nil :background ,deepgravel))))
   `(secondary-selection ((t (:foreground ,darkgravel :background ,tardis))))
   `(fringe ((t (:background ,bg))))
   `(linum ((t (:foreground ,slam-lines :background ,bg))))
   `(vertical-border ((t (:foreground ,gravel))))
   `(highlight ((t (:foreground ,slam-black :background ,dalespale))))
   `(escape-glyph ((t (:foreground ,tardis))))
   `(hl-line ((t (:inherit nil :background ,hl-line))))
   `(minibuffer-prompt ((t (:foreground ,slam-fg))))
   `(mode-line ((t (:box nil :foreground ,slam-fg :background "gray22"))))
   `(mode-line-inactive ((t (:box nil :foreground ,gravel :background "gray16"))))
   `(header-line ((t (:inherit mode-line))))
   `(link ((t (:foreground ,slam-comment :underline t))))
   `(link-visited ((t (:inherit link :foreground ,slam-func))))

   ;; whitespace-mode
   `(trailing-whitespace ((t (:background ,slam-type :foreground ,blackestgravel))))
   `(whitespace-trailing ((t (:background ,slam-type :foreground ,blackestgravel))))
   `(whitespace-empty ((t :background ,slam-str)))
   `(whitespace-line ((t (:background ,deepergravel :foreground ,slam-type))))

   `(whitespace-hspace ((t (:foreground ,deepgravel))))
   `(whitespace-space ((t (:foreground ,deepgravel))))
   `(whitespace-tab ((t (:foreground ,deepgravel))))
   `(whitespace-newline ((t (:foreground ,deepgravel))))

   `(whitespace-indentation ((t (:background ,slam-str :foreground ,slam-def))))
   `(whitespace-space-after-tab ((t (:background ,slam-str :foreground ,slam-def))))
   `(whitespace-space-before-tab ((t (:background ,slam-str :foreground ,slam-def))))

   ;; ruler-mode
   `(ruler-mode-default ((t :inherit linum :underline t)))
   `(ruler-mode-column-number ((t (:foreground ,slam-comment :background ,bg :underline ,slam-lines))))
   `(ruler-mode-fill-column ((t (:foreground ,slam-str :background ,bg :underline ,slam-lines))))
   `(ruler-mode-goal-column ((t (:inherit 'ruler-mode-fill-column))))
   `(ruler-mode-comment-column ((t (:inherit 'ruler-mode-fill-column))))
   `(ruler-mode-tab-stop ((t (:inherit 'ruler-mode-fill-column))))
   `(ruler-mode-current-column ((t (:foreground ,tardis :background ,bg :underline ,slam-lines))))
   `(ruler-mode-margins ((t (:inherit ruler-mode-default))))
   `(ruler-mode-fringes ((t (:inherit ruler-mode-default))))
   `(ruler-mode-pad ((t (:inherit ruler-mode-default))))

   ;; search
   `(isearch ((t (:foreground ,slam-black :background ,slam-type :bold t))))
   `(isearch-fail ((t (:foreground ,slam-def :background ,bg))))
   `(lazy-highlight ((t (:foreground ,slam-black :background ,dalespale))))

   ;; show-paren-mode
   `(show-paren-match ((t (:foreground ,dalespale :background ,bg :bold t))))
   `(show-paren-mismatch ((t (:foreground ,slam-black :background ,slam-def))))

   ;; anzu
   `(anzu-match-1 ((t (:background ,lime :foreground ,slam-black))))
   `(anzu-match-2 ((t (:background ,dalespale :foreground ,slam-black))))
   `(anzu-match-3 ((t (:background ,slam-func :foreground ,slam-black))))
   `(anzu-mode-line ((t (:foreground ,slam-type))))
   `(anzu-replace-to ((t (:background ,tardis :foreground ,slam-black))))

   ;; rainbow-delimiters
   `(rainbow-delimiters-depth-1-face ((t (:foreground ,slam-lines))))
   `(rainbow-delimiters-depth-2-face ((t (:foreground ,dalespale))))
   `(rainbow-delimiters-depth-3-face ((t (:foreground ,slam-type))))
   `(rainbow-delimiters-depth-4-face ((t (:foreground ,slam-func))))
   `(rainbow-delimiters-depth-5-face ((t (:foreground ,tardis))))
   `(rainbow-delimiters-depth-6-face ((t (:foreground ,lime))))
   `(rainbow-delimiters-depth-7-face ((t (:foreground ,toffee))))
   `(rainbow-delimiters-depth-8-face ((t (:foreground ,saltwater))))
   `(rainbow-delimiters-depth-9-face ((t (:foreground ,coffee))))
   `(rainbow-delimiters-unmatched-face ((t (:foreground ,slam-def))))

   ;; eshell
   `(eshell-prompt ((t (:foreground ,tardis))))

   ;; which-function-mode
   `(which-func ((t :inherit font-lock-function-name-face)))

   ;; company
   `(company-echo-common ((t (:foreground ,slam-fg))))
   `(company-preview ((t (:background ,darkgravel :foreground ,slam-fg))))
   `(company-preview-common ((t (:foreground ,slam-str))))
   `(company-preview-search ((t (:foreground ,tardis))))
   `(company-scrollbar-bg ((t (:background ,deepgravel))))
   `(company-scrollbar-fg ((t (:background ,slam-lines))))
   `(company-tooltip ((t (:foreground ,slam-fg :background ,darkgravel))))
   `(company-tooltip-annotation ((t (:foreground ,slam-type :background ,darkgravel))))
   `(company-tooltip-common ((t (:foreground ,slam-str :background ,darkgravel))))
   `(company-tooltip-common-selection ((t (:foreground ,slam-func :background ,darkgravel))))
   `(company-tooltip-mouse ((t (:inherit highlight))))
   `(company-tooltip-selection ((t (:background ,darkgravel :foreground ,slam-func))))
   `(company-template-field ((t (:inherit region))))

   ;; ido et al
   `(ido-first-match ((t (:foreground ,slam-str))))
   `(ido-only-match ((t (:foreground ,slam-func))))
   `(ido-subdir ((t (:foreground ,slam-fg))))
   `(ido-indicator ((t (:foreground ,lime))))
   `(ido-incomplete-regexp ((t (:foreground ,slam-def :weight bold))))

   `(ido-vertical-match-face ((t (:weight normal :underline nil :foreground ,slam-str))))

   `(flx-highlight-face ((t (:foreground ,slam-str :weight normal :underline nil))))

  ;; ivy
   `(ivy-confirm-face ((t :foreground ,lime)))
   `(ivy-current-match ((t :foreground ,slam-str :bold t)))
   `(ivy-match-required-face ((t :foreground ,slam-def)))
   `(ivy-minibuffer-match-face-1 ((t :inherit nil)))
   `(ivy-minibuffer-match-face-2 ((t :inherit nil)))
   `(ivy-minibuffer-match-face-3 ((t :inherit nil)))
   `(ivy-minibuffer-match-face-4 ((t :inherit nil)))
   `(ivy-remote ((t :foreground ,tardis)))

   `(swiper-line-face ((t :inherit nil)))
   `(swiper-match-face-1 ((t :foreground ,slam-fg)))
   `(swiper-match-face-2 ((t :foreground ,bg :background ,dalespale :bold t)))
   `(swiper-match-face-3 ((t :foreground ,bg :background ,slam-type :bold t)))
   `(swiper-match-face-4 ((t :foreground ,bg :background ,tardis :bold t)))

   ;; org
   `(outline-1 ((t (:foreground ,slam-func :height 1.2))))
   `(outline-2 ((t (:foreground ,slam-str))))
   `(outline-3 ((t (:foreground ,brightgravel))))
   `(outline-4 ((t (:foreground ,toffee))))
   `(outline-5 ((t (:foreground ,slam-type))))

   `(org-done ((t (:foreground ,slam-type :weight bold))))
   `(org-todo ((t (:foreground ,dalespale :weight bold))))
   `(org-date ((t (:foreground ,tardis :underline t))))
   `(org-special-keyword ((t (:foreground ,slam-def :weight bold))))
   `(org-document-info ((t (:foreground ,brightgravel))))
   `(org-document-title ((t (:foreground ,slam-fg :family "sans" :height 1.8 :weight bold))))

   ;; erc
   `(erc-default-face ((t (:inherit default))))
   `(erc-notice-face ((t (:inherit font-lock-comment-face))))
   `(erc-nick-default-face ((t (:foreground ,slam-def :bold t))))
   `(erc-nick-msg-face ((t (:inherit erc-nick-default-face))))
   `(erc-my-nick-face ((t (:foreground ,slam-func :bold t))))
   `(erc-current-nick-face ((t (:inherit erc-my-nick-face))))
   `(erc-direct-msg-face ((t (:foreground ,slam-white))))
   `(erc-input-face ((t (:foreground ,slam-type))))
   `(erc-prompt-face ((t (:foreground ,tardis))))
   `(erc-button ((t (:inherit link))))
   `(erc-timestamp-face ((t (:foreground ,lime))))

   ;; notmuch
   `(notmuch-tag-face ((t (:foreground ,slam-type))))

   ;; message
   `(message-cited-text ((t :foreground ,slam-str)))
   `(message-header-cc ((t (:foreground ,slam-fg))))
   `(message-header-name ((t (:foreground ,slam-def))))
   `(message-header-other ((t (:foreground ,slam-fg))))
   `(message-header-subject ((t (:foreground ,slam-func))))
   `(message-header-to ((t (:foreground ,slam-fg))))
   `(message-header-xheader ((t (:foreground ,slam-fg))))
   `(message-mml ((t (:foreground ,slam-comment))))

   ;; magit
   `(magit-bisect-bad ((t (:foreground ,slam-def))))
   `(magit-bisect-good ((t (:foreground ,lime))))
   `(magit-bisect-skip ((t (:foreground ,slam-func))))
   `(magit-blame-heading ((t (:foreground ,slam-comment))))
   `(magit-branch-local ((t (:foreground ,slam-func))))
   `(magit-branch-remote ((t (:foreground ,slam-type))))
   `(magit-diff-added ((t (:background ,darkgravel :foreground ,lime))))
   `(magit-diff-added-highlight ((t (:background ,deepergravel :foreground ,lime))))
   `(magit-diff-base ((t (:background ,darkgravel :foreground ,slam-str))))
   `(magit-diff-base-highlight ((t (:background ,deepergravel :foreground ,slam-str))))
   `(magit-diff-context ((t (:foreground ,slam-comment))))
   `(magit-diff-context-highlight ((t (:background ,darkgravel :foreground ,brightgravel))))
   `(magit-diff-removed ((t (:background ,darkgravel :foreground ,slam-def))))
   `(magit-diff-removed-highlight ((t (:background ,deepergravel :foreground ,slam-def))))
   `(magit-diff-lines-boundary ((t (:foreground ,bg :background ,dalespale))))
   `(magit-diff-lines-heading ((t (:background ,dalespale :foreground ,bg))))
   `(magit-diffstat-added ((t (:foreground ,lime :background ,bg))))
   `(magit-diffstat-removed ((t (:foreground ,slam-def :background ,bg))))
   `(magit-dimmed ((t (:inherit shadow))))
   `(magit-header-line ((t (:foreground ,slam-str))))
   `(magit-log-author ((t (:foreground ,slam-str))))
   `(magit-log-date ((t (:foreground ,brightgravel))))
   `(magit-process-ng ((t (:inherit error))))
   `(magit-process-ok ((t (:foreground ,lime))))
   `(magit-section-heading ((t (:foreground ,slam-str))))
   `(magit-section-heading-selection ((t (:foreground ,dalespale))))

   ;; smart-mode-line
   `(sml/global ((t (:foreground ,slam-fg))))
   `(sml/vc-edited ((t (:foreground ,slam-type))))
   `(sml/vc ((t (:foreground ,slam-func))))
   `(sml/modified ((t (:foreground ,slam-def :bold t))))
   `(sml/position-percentage ((t (:foreground ,slam-func))))

   ;; clojure
   `(clojure-keyword-face ((t (:foreground ,slam-func))))
   `(clojure-interop-method-face ((t (:foreground ,slam-fg))))

   ;; diff-hl
   `(diff-hl-insert ((t ,(if slam-diff-hl-inverse
                             `(:background ,bg :foreground ,lime)
                           `(:background ,lime :foreground ,bg)))))
   `(diff-hl-delete ((t ,(if slam-diff-hl-inverse
                             `(:background ,bg :foreground ,slam-type)
                           `(:background ,slam-type :foreground ,bg)))))
   `(diff-hl-change ((t ,(if slam-diff-hl-inverse
                             `(:background ,bg :foreground ,slam-str)
                           `(:background ,slam-str :foreground ,bg)))))))

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'slam)
