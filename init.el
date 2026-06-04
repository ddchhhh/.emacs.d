(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu"   . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure nil)


(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)

(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)

;; 主字体
(set-face-attribute 'default nil
                    :family "Iosevka Nerd Font"
                    :height 120)

;; 中文字体
(dolist (charset '(han cjk-misc kana bopomofo))
  (set-fontset-font t charset
                    (font-spec :family "Microsoft YaHei UI")))

;; Emoji
(set-fontset-font t 'symbol
                  (font-spec :family "Segoe UI Emoji")
                  nil 'append)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Theme
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; (use-package doom-themes
;;  :config
;;  (load-theme 'doom-dracula t))

;; ;; doom-nord
;; ;; doom-dracula


;; (use-package modus-themes
;;   :ensure t
;;   :config
;;   (setq modus-themes-bold-constructs t
;;         modus-themes-italic-constructs t
;;         modus-themes-mixed-fonts t
;;         modus-themes-prompts '(bold intense)
;;         modus-themes-headings '(1 1.1 1.1 1.1))

;;   (mapc #'disable-theme custom-enabled-themes)
;;   (load-theme 'modus-operandi t)) ;; 或 modus-operandi（浅色）'modus-vivendi


;; (use-package solarized-theme
;;   :ensure t
;;   :config
;;   (setq solarized-use-variable-pitch nil
;;         solarized-scale-org-headlines nil)

;;   (mapc #'disable-theme custom-enabled-themes)
;;   (load-theme 'solarized-light t)) ;; 或 solarized-light


(use-package catppuccin-theme
  :ensure t
  :config
  (setq catppuccin-flavor 'macchiato) ;; latte / frappe / macchiato / mocha

  (mapc #'disable-theme custom-enabled-themes)
  (load-theme 'catppuccin t))

;; (use-package zenburn-theme
;;   :ensure t
;;   :config
;;   (load-theme 'zenburn t))


;; (use-package ef-themes
;;   :ensure t
;;   :config
;;   (load-theme 'ef-night t))




(use-package all-the-icons
  :ensure t
  :if (display-graphic-p)
  :init
  (unless (member "all-the-icons" (font-family-list))
    (ignore-errors
      (all-the-icons-install-fonts t))))

;; =========================
;; dired icons
;; =========================
(use-package all-the-icons-dired
  :ensure t
  :hook (dired-mode . all-the-icons-dired-mode))



(setq all-the-icons-dired-monochrome nil)
(setq all-the-icons-color-icons t)

(use-package dashboard
  :ensure t
  :after all-the-icons   ;; ⭐关键：强制顺序
  :init
  (setq dashboard-startup-banner "~/.emacs.d/evan-emacs-banner.png"
        dashboard-banner-logo-title "Welcome to Emacs!"
        dashboard-icon-type 'all-the-icons
        dashboard-set-heading-icons t
        dashboard-set-file-icons t
        dashboard-center-content t
        dashboard-show-shortcuts nil
        dashboard-set-navigator t
        dashboard-items '((recents  . 10)
                          (projects . 5)
                          (bookmarks . 5)))
  :config
  (dashboard-setup-startup-hook))


(use-package orderless
  :init
  (setq completion-styles '(orderless)
        completion-category-defaults nil
        completion-category-overrides nil))

(use-package ivy
  :init
  (setq ivy-use-virtual-buffers t
        ivy-count-format "(%d/%d) ")
  :config
  (ivy-mode 1))

(use-package counsel
  :after ivy
  :bind (("M-x" . counsel-M-x)
         ("C-x C-f" . counsel-find-file)
         ("C-x b" . counsel-switch-buffer)
         ("C-c k" . counsel-rg)
         ("C-c g" . counsel-git))
  :config
  ;; ⭐M-x fuzzy 行为统一
  (setq ivy-re-builders-alist
        '((counsel-M-x . ivy--regex-fuzzy)
          (t . ivy--regex-plus)))
  (counsel-mode 1))

(use-package swiper
  :after ivy)

(use-package orderless
  :init
  (setq completion-styles '(orderless)
        completion-category-defaults nil))

(use-package ivy
  :bind (("C-s" . swiper)
         ("C-r" . swiper-backward))
  :config
  (ivy-mode 1))

(use-package counsel
  :after ivy
  :bind (("M-x" . counsel-M-x)      ; 确保 M-x 绑定正确
         ("C-x C-f" . counsel-find-file)
         ("C-x b" . counsel-switch-buffer)
         ("C-c k" . counsel-rg)
         ("C-c g" . counsel-git))
  :config
  (counsel-mode 1))

(use-package swiper
  :after ivy)


(use-package ivy-posframe
  :ensure t
  :after ivy
  :config
  (ivy-posframe-mode 1)

  (setq ivy-posframe-display-functions-alist
        '((t . ivy-posframe-display-at-frame-center))))


(use-package avy
  :ensure t
  :bind
  (("C-:" . avy-goto-char)
   ("C-'" . avy-goto-char-2)
   ("M-g w" . avy-goto-word-1)
   ("M-g l" . avy-goto-line)))


(use-package ace-window
  :ensure t
  :bind (("C-x o" . ace-window))
  :config
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)))

;;(setq aw-keys '(?1 ?2 ?3 ?4 ?5 ?6 ?7 ?8 ?9))

(use-package magit
  :ensure t
  :bind (("C-x g" . magit-status)
         ("C-c g" . magit-status)))

(use-package multiple-cursors
  :ensure t
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C->"         . mc/mark-next-like-this)
         ("C-<"         . mc/mark-previous-like-this)
         ("C-c C-<"     . mc/mark-all-like-this)))


(use-package expand-region
  :ensure t
  :bind (("C-=" . er/expand-region)))

(use-package smartparens
  :ensure t
  :config
  (smartparens-global-mode 1))

(use-package treemacs
  :ensure t
  :bind ("C-x t t" . treemacs))


(use-package flycheck
  :ensure t
  :init
  (global-flycheck-mode))

(use-package rainbow-delimiters
  :ensure t
  :hook (prog-mode . rainbow-delimiters-mode))

(defun my/enable-relative-line-numbers ()
  (setq display-line-numbers 'relative))

(add-hook 'prog-mode-hook #'my/enable-relative-line-numbers)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(delete-selection-mode 1)

(use-package undo-tree
  :ensure t
  :init
  (global-undo-tree-mode 1)

  ;; 保存历史（很重要）
  (setq undo-tree-auto-save-history t)
  (setq undo-tree-history-directory-alist
        '(("." . "~/.emacs.d/undo")))

  ;; 不污染文件
  (setq undo-tree-history-directory-alist
        `(("." . ,(concat user-emacs-directory "undo")))))


;; (use-package org-superstar
;;   :ensure t
;;   :hook (org-mode . org-superstar-mode))

(use-package org-bullets
  :ensure t
  :hook (org-mode . org-bullets-mode))

(setq org-agenda-files '("~/org"))
(global-set-key (kbd "C-c a") 'org-agenda)

(use-package org-modern
  :ensure t
  :hook (org-mode . org-modern-mode))

(require 'org-tempo)




(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(ace-window all-the-icons-completion all-the-icons-dired avy
		catppuccin-theme consult corfu counsel dashboard
		doom-modeline doom-themes ef-themes emojify
		expand-region flycheck ivy-posframe ivy-prescient
		ivy-rich magit marginalia modus-themes
		multiple-cursors nerd-icons-completion
		nerd-icons-corfu nerd-icons-dired orderless
		org-bullets org-modern posframe rainbow-delimiters
		smartparens solarized-theme treemacs undo-tree vertico
		vterm zenburn-theme)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )


