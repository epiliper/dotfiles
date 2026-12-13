;;; -*- lexical-binding: t; -*-
(add-to-list 'default-frame-alist '(inhibit-double-buffering . t))
(load-theme 'modus-operandi t)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(exit-splash-screen)
(menu-bar-mode 0)
(tool-bar-mode 0)
(global-display-line-numbers-mode 1)
(windmove-default-keybindings)



(setq ep-dark-mode nil)
(defun toggle-dark-mode ()
  "toggle dark mode on and off"
  (interactive)
  (setq ep-dark-mode (not ep-dark-mode))
  (if ep-dark-mode
      (load-theme 'modus-vivendi t)
    (load-theme 'modus-operandi t))
  )

(toggle-dark-mode)

(keymap-global-set "C-t" #'toggle-dark-mode)


;; disable temp files
(setq make-backup-files nil)
(setq auto-save-default nil)
(setq create-lockfiles nil)

;; thank god for electric-pair-mode
(electric-pair-mode)

(setq inhibit-startup-screen t)
      
(set-face-attribute 'default nil :family "JetBrainsMono Nerd Font Mono")
(set-face-attribute 'fixed-pitch nil :family "JetBrainsMono Nerd Font Mono")
(set-face-attribute 'fixed-pitch-serif nil :family "JetBrainsMono Nerd Font Mono")
(set-face-attribute 'variable-pitch nil :family "JetBrainsMono Nerd Font Mono")
(set-face-attribute 'default nil :height 180)

(setq help-window-select t)

;; Enable Vertico.
(use-package vertico
  ;; :custom
  ;; (vertico-scroll-margin 0) ;; Different scroll margin
  ;; (vertico-count 20) ;; Show more candidates
  ;; (vertico-resize t) ;; Grow and shrink the Vertico minibuffer
  ;; (vertico-cycle t) ;; Enable cycling for `vertico-next/previous'
  :init
  (vertico-mode))


;; Enable rich annotations using the Marginalia package
(use-package marginalia
  ;; Bind `marginalia-cycle' locally in the minibuffer.  To make the binding
  ;; available in the *Completions* buffer, add it to the
  ;; `completion-list-mode-map'.
  :bind (:map minibuffer-local-map
         ("M-A" . marginalia-cycle))

  ;; The :init section is always executed.
  :init

  ;; Marginalia must be activated in the :init section of use-package such that
  ;; the mode gets enabled right away. Note that this forces loading the
  ;; package.
  (marginalia-mode))

(use-package hotfuzz
  :ensure t
  :custom
  (completion-styles '(hotfuzz partial-completion basic))
  (completion-category-defaults nil)
  (completion-category-overrides nil))

;; typst-related stuff
(use-package typst-ts-mode
  :vc (:url "https://codeberg.org/meow_king/typst-ts-mode.git"))

(use-package eglot)
(setq eglot-sync-connect nil)

;; format on save
(add-hook 'eglot-managed-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'eglot-format-buffer nil t)))
;; add tinymist lsp
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '(typst-ts-mode . ("tinymist"))))

(setq typst-ts-preview-function (lambda (pdf) (start-process "zathura" nil "zathura" pdf)))

(setq eglot-ignored-server-capabilities '(:inlayHintProvider))
(dolist (hook '(rust-mode-hook rust-ts-mode-hook
			       python-base-mode-hook
			       c-mode-hook c-ts-mode-hook
			       c++-mode-hook c++-ts-mode-hook
			       typst-ts-mode-hook))
  (add-hook hook #'eglot-ensure))

;; Below is stuff I didn't write

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(hotfuzz marginalia vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
