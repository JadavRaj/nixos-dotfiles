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
  ];
  extraConfig = ''
    (setq standard-indent 2)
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
  '';
  };

  # Emacs is running as a daemon here, accesible via the "emacsclient" command
  services.emacs = {
  enable = true;
  defaultEditor = true;
  };
}
