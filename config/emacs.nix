{config, pkgs, ...}:

{
  programs.emacs = {
  enable = true;
  package = pkgs.emacs; # replace with pkgs.emacs-gtk if desired
  extraPackages = epkgs: [
    epkgs.nix-mode
    epkgs.nixfmt
    epkgs.vterm
    epkgs.org
    epkgs.auctex
    epkgs.leuven-theme
    epkgs.geiser
    epkgs.geiser-guile
  ];

  # extraConfig = builtins.readFile ./emacs_config.el;

  extraConfig = ''
    (setq standard-indent 2)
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

    (load-theme 'leuven-dark t)
    (ido-mode t)
    (setq ido-enable-flex-matching t) ;; enable fuzzy matching

    ;; Initialize Geiser and set Guile as the default Scheme implementation
    (with-eval-after-load 'geiser
      (setq geiser-default-implementation 'guile))

    ;; Optional: Automatically start Geiser when opening Scheme files
    (add-hook 'scheme-mode-hook 'geiser-mode)
  '';

  };

  # Emacs is running as a daemon here, accesible via the "emacsclient" command
  services.emacs = {
  enable = true;
  defaultEditor = true;
  };
}
