;; ==========================================
;; 1. NATIVE CORE SETTINGS (Fast & Minimal)
;; ==========================================
(setq inhibit-startup-screen t)         ; Disable splash screen
(setq initial-scratch-message "")       ; Clean *scratch* buffer
(setq make-backup-files nil)            ; Disable messy file~ backups
(setq create-lockfiles nil)             ; Disable .#lockfiles
(setq auto-save-default nil)            ; Disable auto-save files

;; Clean UI elements
(when (fboundp 'menu-bar-mode) (menu-bar-mode -1))
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))

;; Visual comforts
(global-display-line-numbers-mode t)    ; Show line numbers
(electric-pair-mode 1)                  ; Auto-close brackets/parents

;; Set the default font to DejaVu Sans Mono with specific size and weight
(set-face-attribute 'default nil
                    :height 130 :weight 'normal :family "Monospace")


;; ==========================================
;; 2. PACKAGE MANAGER CONFIGURATION (ELPA/MELPA)
;; ==========================================
;;(require 'package)

;;(setq package-archives '(("melpa" . "https://melpa.org/packages/")
;;                         ("gnu" . "https://elpa.gnu.org/packages/")
;;                         ("nongnu" . "https://elpa.nongnu.org/nongnu/")))
;;(package-initialize)

;; Force Emacs to download the package index if it has never done so
;;(unless package-archive-contents
;;  (package-refresh-contents))

;;(require 'use-package)
;;(setq use-package-always-ensure t)

;; setting zenburn theme
;;(use-package zenburn-theme
;;  :config
;;  (load-theme 'zenburn t))

(load-theme 'leuven-dark t)

;; ==========================================
;; 3. THE RE-ENGINEERED AUCTEX SETUP
;; ==========================================
;;(use-package auctex
;;  :ensure t
;;  :defer t
;;  :mode ("\\.tex\\'" . LaTeX-mode)
;;  :config
;;  (setq TeX-parse-self t)               ; Parse documents for style files
;;  (setq TeX-auto-save t)                ; Auto-save style hooks
;;  (add-hook 'LaTeX-mode-hook #'visual-line-mode)) ; Soft word wrapping

;; turn on reftex mode
;;(add-hook 'LaTeX-mode-hook 'turn-on-reftex)   ; with AUCTeX LaTeX mode
;;(setq reftex-plug-into-AUCTeX t)  ; integrate reftex with auctex
;; ==========================================
;; 4. PASTE YOUR PREVIOUS CUSTOM SETTINGS HERE
;; ==========================================
;; Open your old ~/.emacs.d.bak/post-init.el file.
;; Copy your old custom hotkeys, themes, or custom variables and paste them below:


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("f64217e4490453cac52044afb625f71a7f034f109f4bd1ed7153768a9688701c"
     default))
 '(org-agenda-files
   '("~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/research-paper/under-review.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/erp/timetable-change.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/erp/enrollment.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/erp/teaching_scheme.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/erp/erp.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/course-completion/course-completion-eep.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/course-completion/course-completion-iks.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/course-completion/course-completion-eesps.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/course-completion/course-completion-cp.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/activities_27.org"
     "~/gentoo/home/raj/Documents/onedrive/AIIE/org-files/2026/odd-2026/work_diary/diary_2026.org"))
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;; Enable IDO mode
;;(require 'ido)
(ido-mode t)
(setq ido-enable-flex-matching t) ;; enable fuzzy matching

;; =========================================================
;;     5.0 IMPLEMENTED FROM MINIMAL EMACS SETUP
;; =========================================================


;; Dired buffers: Automatically hide file details (permissions, size,
;; modification date, etc.) and all the files in the `dired-omit-files' regular
;; expression for a cleaner display.
(add-hook 'dired-mode-hook #'dired-hide-details-mode)

;; Hide files from dired
(setq dired-omit-files (concat "\\`[.]\\'"
                               "\\|\\(?:\\.js\\)?\\.meta\\'"
                               "\\|\\.\\(?:elc|a\\|o\\|pyc\\|pyo\\|swp\\|class\\)\\'"
                               "\\|^\\.DS_Store\\'"
                               "\\|^\\.\\(?:svn\\|git\\)\\'"
                               "\\|^\\.ccls-cache\\'"
                               "\\|^__pycache__\\'"
                               "\\|^\\.project\\(?:ile\\)?\\'"
                               "\\|^flycheck_.*"
                               "\\|^flymake_.*"))
(add-hook 'dired-mode-hook #'dired-omit-mode)

;; dired: Group directories first
(with-eval-after-load 'dired
  (let ((args "--group-directories-first -ahlv"))
    (when (or (eq system-type 'darwin) (eq system-type 'berkeley-unix))
      (if-let* ((gls (executable-find "gls")))
          (setq insert-directory-program gls)
        (setq args nil)))
    (when args
      (setq dired-listing-switches args))))

;; Enables visual indication of minibuffer recursion depth after initialization.
(add-hook 'after-init-hook #'minibuffer-depth-indicate-mode)

;; Configure Emacs to ask for confirmation before exiting
(setq confirm-kill-emacs 'y-or-n-p)

;; Enabled backups save your changes to a file intermittently
(setq make-backup-files t)
(setq vc-make-backup-files t)
(setq kept-old-versions 10)
(setq kept-new-versions 10)

;; When tooltip-mode is enabled, certain UI elements (e.g., help text,
;; mouse-hover hints) will appear as native system tooltips (pop-up windows),
;; rather than as echo area messages. This is useful in graphical Emacs sessions
;; where tooltips can appear near the cursor.
(setq tooltip-hide-delay 20)    ; Time in seconds before a tooltip disappears (default: 10)
(setq tooltip-delay 0.4)        ; Delay before showing a tooltip after mouse hover (default: 0.7)
(setq tooltip-short-delay 0.08) ; Delay before showing a short tooltip (Default: 0.1)
(tooltip-mode 1)

;; Keep unmodified buffers A/B/C at session end
(setq ediff-keep-variants t)

;; Automatically apply verified, safe file-local variables. This eliminates
;; confirmation prompts when loading files, while ensuring that unauthorized or
;; risky configurations are silently ignored.
(setq enable-local-variables :safe)

;; extra after minimal-emacs setting from https://github.com/jamescherti/minimal-emacs.d#install-minimal-emacsd

;; Enable IDO mode
(require 'ido)
(ido-mode t)
(setq ido-enable-flex-matching t) ;; enable fuzzy matching


;; When a TODO is set to a done state, record a timestamp
(setq org-log-done 'time)

;; Follow the links
(setq org-return-follows-link  t)

;; Associate all org files with org mode
(add-to-list 'auto-mode-alist '("\\.org\\'" . org-mode))

;; Make the indentation look nicer
(add-hook 'org-mode-hook 'org-indent-mode)

;; Remap the change priority keys to use the UP or DOWN key
(define-key org-mode-map (kbd "C-c <up>") 'org-priority-up)
(define-key org-mode-map (kbd "C-c <down>") 'org-priority-down)

;; Shortcuts for storing links, viewing the agenda, and starting a capture
(define-key global-map "\C-cl" 'org-store-link)
(define-key global-map "\C-ca" 'org-agenda)
(define-key global-map "\C-cc" 'org-capture)

;; When you want to change the level of an org item, use SMR
(define-key org-mode-map (kbd "C-c C-g C-r") 'org-shiftmetaright)

;; Hide the markers so you just see bold text as BOLD-TEXT and not *BOLD-TEXT*
(setq org-hide-emphasis-markers t)

;; Wrap the lines in org mode so that things are easier to read
(add-hook 'org-mode-hook 'visual-line-mode)

;; Custom Key Bindings
(global-set-key (kbd "<f5>") 'bh/org-todo)
(global-set-key (kbd "<S-f5>") 'bh/widen)
(global-set-key (kbd "<f7>") 'bh/set-truncate-lines)
(global-set-key (kbd "<f8>") 'org-cycle-agenda-files)
(global-set-key (kbd "<f9> c") 'calendar)

(global-set-key (kbd "<f9> I") 'bh/punch-in)
(global-set-key (kbd "<f9> O") 'bh/punch-out)

(global-set-key (kbd "<f9> o") 'bh/make-org-scratch)

(global-set-key (kbd "<f9> s") 'bh/switch-to-scratch)

(global-set-key (kbd "<f9> t") 'bh/insert-inactive-timestamp)
(global-set-key (kbd "<f9> T") 'bh/toggle-insert-inactive-timestamp)

(global-set-key (kbd "<f9> v") 'visible-mode)
(global-set-key (kbd "<f9> l") 'org-toggle-link-display)
(global-set-key (kbd "<f9> SPC") 'bh/clock-in-last-task)
(global-set-key (kbd "C-<f9>") 'previous-buffer)
(global-set-key (kbd "M-<f9>") 'org-toggle-inline-images)
(global-set-key (kbd "C-x n r") 'narrow-to-region)
(global-set-key (kbd "C-<f10>") 'next-buffer)
(global-set-key (kbd "<f11>") 'org-clock-goto)
(global-set-key (kbd "C-<f11>") 'org-clock-in)
(global-set-key (kbd "C-s-<f12>") 'bh/save-then-publish)
(global-set-key (kbd "C-c c") 'org-capture)

(defun bh/set-truncate-lines ()
  "Toggle value of truncate-lines and refresh window display."
  (interactive)
  (setq truncate-lines (not truncate-lines))
  ;; now refresh window display (an idiom from simple.el):
  (save-excursion
    (set-window-start (selected-window)
                      (window-start (selected-window)))))

(defun bh/make-org-scratch ()
  (interactive)
  (find-file "/tmp/publish/scratch.org")
  (gnus-make-directory "/tmp/publish"))

(defun bh/switch-to-scratch ()
  (interactive)
  (switch-to-buffer "*scratch*"))

(setq org-todo-keyword-faces
      (quote (("TODO" :foreground "red" :weight bold)
              ("NEXT" :foreground "blue" :weight bold)
              ("DONE" :foreground "forest green" :weight bold)
              ("WAITING" :foreground "orange" :weight bold)
              ("HOLD" :foreground "magenta" :weight bold)
              ("CANCELLED" :foreground "forest green" :weight bold))))

;; Set your main Org directory path
;;(setq org-directory " ~/Documents/onedrive/AIIE/org-files/")

;; Tell the agenda to monitor the entire directory
;;(setq org-agenda-files '(" ~/Documents/onedrive/AIIE/org-files/"))
