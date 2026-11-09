{config, pkgs, ... }:

let
  tex = (pkgs.texliveBasic.withPackages (
    ps: with ps; [
      dvisvgm dvipng # for preview and export as html
      wrapfig amsmath ulem hyperref capt-of
      pgf beamer hyphenat textpos
      xfrac xcolor caption multirow
      circuitikz fpl mathpazo psnfss
      booktabs
      #(setq org-latex-compiler "lualatex")
      #(setq org-preview-latex-default-process 'dvisvgm)
   ]));
in
{
  
  home.username = "raj";
  home.homeDirectory = "/home/raj";
  home.stateVersion = "26.05";
  

  # set cursor size and dpi for 4k monitor
  xresources.properties = {
    "Xcursor.size" = 16;
    "Xft.dpi" = 172;
  };

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false; # Disabling this stops Home Manager from forcing a default environment setup
    extraConfig = " ";      # A single space bypasses the empty config error safely     

    #plugins = [
    #  inputs.hyprland-plugins.packages.${pkgs.stdenv.hostPlatform.system}.PLUGIN_NAME
    #];
  };

  xdg.configFile."hypr/hyprland.lua".text = ''
  --Write your entire custom Lua layout here manually
  --Or use `source = ./path/to/local/hyprland.lua;` to copy it from your local nix directory
  source = ~/.config/hypr/hyprland.lua;
  '';
  
  programs.kitty.enable = true; 
    
  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    fastfetch
    unzip
    eza # A modern replacement for ‘ls’   
    file
    which
    tree
    btop  # replacement of htop/nmon    
    lsof # list open files
    sysstat
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb
    tex
    kdePackages.okular
    libreoffice-qt6-fresh
    feh
    guile
  ];

  imports = [
    ./config/emacs.nix
    ./config/swaylock.nix
    ./config/bash.nix
    ./config/alacritty.nix
    ./config/git.nix
    ./config/starship.nix
  ];  
}
