
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Package
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(require 'package)

(setq package-archives
      '(("melpa"  . "https://melpa.org/packages/")
        ("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)

(setq use-package-always-ensure t)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Encoding
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; UI
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Fonts
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; English
(set-face-attribute 'default nil
                    :family "Iosevka Nerd Font"
                    :height 120)

;; Chinese
(dolist (charset '(han cjk-misc kana bopomofo))
  (set-fontset-font
   t charset
   (font-spec :family "Microsoft YaHei UI")))

;; Emoji
(set-fontset-font
 t 'symbol
 (font-spec :family "Segoe UI Emoji")
 nil
 'append)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Theme
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package catppuccin-theme
  :ensure t)

(use-package modus-themes
  :ensure t)

(use-package zenburn-theme
  :ensure t)


;; (use-package catppuccin-theme
;;   :config
;;   (setq catppuccin-flavor 'macchiato)
;;   (mapc #'disable-theme custom-enabled-themes)
;;   (load-theme 'catppuccin t))

;; (defun my/load-theme (theme)
;;   (interactive
;;    (list (intern (completing-read "Load theme: "
;;                                   '(catppuccin
;;                                     modus-vivendi
;;                                     modus-operandi
;;                                     zenburn
;;                                     doom-dracula
;;                                     doom-one)))))
;;   (mapc #'disable-theme custom-enabled-themes)
;;   (load-theme theme t))


;; (global-set-key (kbd "C-c t") #'my/load-theme)

(defvar my/themes
  '(catppuccin
    modus-vivendi
    modus-operandi
    zenburn
    doom-dracula
    doom-one)
  "Themes to cycle through.")

(defvar my/current-theme-index -1
  "Current theme index.")

(defun my/apply-theme (theme)
  "Load THEME safely."
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme theme t)
  (message "Theme: %s" theme))

(defun my/init-theme ()
  "Set default theme to catppuccin."
  (setq my/current-theme-index 0)
  (my/apply-theme (nth my/current-theme-index my/themes)))

(defun my/cycle-theme ()
  "Cycle through themes."
  (interactive)
  (setq my/current-theme-index
        (% (1+ my/current-theme-index)
           (length my/themes)))
  (my/apply-theme
   (nth my/current-theme-index my/themes)))

(global-set-key (kbd "C-c t") #'my/cycle-theme)

(my/init-theme)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Nerd Icons
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package nerd-icons)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Dired Icons
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package nerd-icons-dired
  :hook
  (dired-mode . nerd-icons-dired-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Dashboard
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package dashboard
  :after nerd-icons
  :init
  (setq dashboard-banner-logo-title "Welcome to Emacs!"

        dashboard-icon-type 'nerd-icons

        dashboard-set-heading-icons t
        dashboard-set-file-icons t

        dashboard-center-content t
        dashboard-show-shortcuts nil
        dashboard-set-navigator t

        dashboard-items
        '((recents . 10)
          (projects . 5)
          (bookmarks . 5)))

  :config
  (dashboard-setup-startup-hook))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Completion
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Ivy
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package ivy
  :ensure t
  :diminish
  :bind
  (("C-s" . swiper)
   ("C-r" . swiper-backward))
  :init
  (setq ivy-use-virtual-buffers t
        ivy-count-format "(%d/%d) "
        ivy-initial-inputs-alist nil)
  :config
  (ivy-mode 1))

(use-package counsel
  :ensure t
  :after ivy
  :bind
  (("M-x" . counsel-M-x)
   ("C-x C-f" . counsel-find-file)
   ("C-x b" . counsel-switch-buffer)
   ("C-c k" . counsel-rg)
   ("C-c g" . counsel-git))
  :config
  (setq ivy-re-builders-alist
        '((t . ivy--regex-fuzzy)))
  (counsel-mode 1))

(use-package swiper
  :ensure t
  :after ivy)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Ivy Posframe
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package ivy-posframe
  :after ivy
  :ensure t
  :config
  (ivy-posframe-mode 1)

  (setq ivy-posframe-display-functions-alist
        '((t . ivy-posframe-display-at-frame-center))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Avy
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package avy
  :bind
  (("C-:" . avy-goto-char)
   ("M-g w" . avy-goto-word-1)
   ("M-g l" . avy-goto-line)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Ace Window
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package 
  ace-window
  :bind
  (("C-x o" . ace-window))

  :config

  ;; 使用数字选择窗口
  (setq aw-keys
        '(?1 ?2 ?3 ?4 ?5 ?6 ?7 ?8 ?9))

  ;; 放大提示字符
  (custom-set-faces
   '(aw-mode-line-face
     ((t (:inherit mode-line-emphasis
                   :weight bold
                   :height 200))))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Magit
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package magit
  :bind
  (("C-x g" . magit-status)
   ("C-c g" . magit-status)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Multiple Cursors
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package multiple-cursors
  :bind
  (("C-c m m" . mc/edit-lines)
   ("C-c m n"         . mc/mark-next-like-this)
   ("C-c m p"         . mc/mark-previous-like-this)
   ("C-c m a"     . mc/mark-all-like-this)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Expand Region
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package expand-region
  :bind
  (("C-=" . er/expand-region)))

(use-package amx
 :ensure t
 :init (amx-mode))

(use-package mwim
  :ensure t
  :bind (("C-a" . mwim-beginning-of-code-or-line)
         ("C-e" . mwim-end-of-code-or-line)))


(use-package marginalia
 :ensure t
 :init (marginalia-mode)
 :bind (:map minibuffer-local-map
	     ("M-A" . marginalia-cycle)))

(use-package iedit
  :ensure t
  :bind (("C-c ;" . iedit-mode)
         ("C-c i" . iedit-mode)))
(use-package company
 :ensure t
 :init (global-company-mode)
 :config
 (setq company-minimum-prefix-length 1) ;
 (setq company-tooltip-align-annotations t)
 (setq company-idle-delay 0.0)
 ;;(setq company-show-numbers t) ;; 
 (setq company-selection-wrap-around t)
 (setq company-transformers '(company-sort-by-occurrence)))

(use-package company-box
   :ensure t
   :if window-system
   :hook (company-mode . company-box-mode))


(use-package yasnippet
 :ensure t
 :hook
 (prog-mode . yas-minor-mode)
 :config
 (yas-reload-all)
 ;; add company-yasnippet to company-backends
 (defun company-mode/backend-with-yas (backend)
  (if (and (listp backend) (member 'company-yasnippet backend))
   backend
   (append (if (consp backend) backend (list backend))
        '(:with company-yasnippet))))
 (setq company-backends (mapcar #'company-mode/backend-with-yas company-backends))
 ;; unbind <TAB> completion
 (define-key yas-minor-mode-map [(tab)]    nil)
 (define-key yas-minor-mode-map (kbd "TAB")  nil)
 (define-key yas-minor-mode-map (kbd "<tab>") nil)
 :bind
 (:map yas-minor-mode-map ("S-<tab>" . yas-expand)))
  
(use-package yasnippet-snippets
 :ensure t
 :after yasnippet)




;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Smartparens
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package smartparens
  :config
  (smartparens-global-mode 1))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Treemacs
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package treemacs
  :bind
  (("C-x t t" . treemacs)))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Flycheck
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package flycheck
 :ensure t
 :config
 (setq truncate-lines nil) ; 如果单行信息很长会自动换行
 :hook
 (prog-mode . flycheck-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Rainbow Delimiters
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package rainbow-delimiters
  :hook
  (prog-mode . rainbow-delimiters-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Relative Line Numbers
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun my/enable-relative-line-numbers ()
  (setq display-line-numbers 'relative))

(add-hook 'prog-mode-hook #'my/enable-relative-line-numbers)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Replace Selection
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(delete-selection-mode 1)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Undo Tree
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package undo-tree
  :init

  (global-undo-tree-mode 1)

  (setq undo-tree-auto-save-history t)

  (setq undo-tree-history-directory-alist
        `(("." . ,(concat user-emacs-directory "undo")))))


(use-package doom-modeline
  :ensure t
  :init
  (doom-modeline-mode 1))


(setq doom-modeline-icon t)
(setq doom-modeline-major-mode-icon t)
(setq doom-modeline-major-mode-color-icon t)
(setq doom-modeline-buffer-state-icon t)
(setq doom-modeline-buffer-modification-icon t)



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Org Mode
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package org
  :ensure nil
  :config
  (setq org-startup-indented t
        org-hide-emphasis-markers t
        org-ellipsis " ▼"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Org Bullets
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package org-bullets
  :hook
  (org-mode . org-bullets-mode))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Org Tempo
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(require 'org-tempo)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Org Agenda
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq org-agenda-files
      '("~/org"))

(global-set-key
 (kbd "C-c a")
 #'org-agenda)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Useful Org Templates
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(add-to-list 'org-structure-template-alist
             '("el" . "src emacs-lisp"))

(add-to-list 'org-structure-template-alist
             '("py" . "src python"))

(add-to-list 'org-structure-template-alist
             '("sh" . "src shell"))

(add-to-list 'org-structure-template-alist
             '("js" . "src javascript"))

(add-to-list 'org-structure-template-alist
             '("cpp" . "src cpp"))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Backup Files
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq backup-directory-alist
      `(("." . ,(concat user-emacs-directory "backups"))))

(setq auto-save-file-name-transforms
      `((".*"
         ,(concat user-emacs-directory "auto-save/")
         t)))

(make-directory
 (concat user-emacs-directory "backups")
 t)

(make-directory
 (concat user-emacs-directory "auto-save")
 t)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Misc
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq ring-bell-function 'ignore)

(fset 'yes-or-no-p 'y-or-n-p)

(global-auto-revert-mode 1)

(save-place-mode 1)

(savehist-mode 1)

(recentf-mode 1)

(setq recentf-max-saved-items 100)

(show-paren-mode 1)

(electric-pair-mode 1)

(global-display-line-numbers-mode nil)

(column-number-mode)

(size-indication-mode)

(global-hl-line-mode 1)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Custom
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-agenda-files '("~/org"))
 '(package-selected-packages
   '(all-the-icons-completion all-the-icons-dired amx catppuccin-theme
			      company company-box consult corfu
			      counsel dashboard doom-modeline
			      doom-themes ef-themes emojify
			      expand-region flycheck iedit
			      ivy-posframe ivy-prescient ivy-rich
			      magit marginalia multiple-cursors mwim
			      nerd-icons-completion nerd-icons-corfu
			      nerd-icons-dired orderless org-bullets
			      org-modern org-superstar
			      rainbow-delimiters smartparens
			      solarized-theme treemacs undo-tree
			      vertico vterm yasnippet
			      yasnippet-snippets zenburn-theme)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(aw-mode-line-face ((t (:inherit mode-line-emphasis :weight bold :height 200)))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Startup
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; 启动时打开 Dashboard
(setq initial-buffer-choice
      (lambda ()
        (get-buffer-create dashboard-buffer-name)))

;; 启动信息更简洁
(setq inhibit-startup-screen t)
(setq inhibit-startup-message t)
(setq inhibit-startup-echo-area-message user-login-name)

;; scratch buffer 初始内容为空
(setq initial-scratch-message "")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Performance
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; 提高垃圾回收阈值，加快启动速度
(setq gc-cons-threshold (* 100 1024 1024))

;; 读取进程输出更快（LSP 等场景有帮助）
(setq read-process-output-max (* 1024 1024))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Encoding
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setq-default buffer-file-coding-system 'utf-8-unix)

(prefer-coding-system 'utf-8)



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Final
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;(provide 'init)

;;; init.el ends here



