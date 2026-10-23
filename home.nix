{config, pkgs, ... }:

let
  tex = (pkgs.texliveBasic.withPackages (
    ps: with ps; [
      dvisvgm dvipng # for preview and export as html
      wrapfig amsmath ulem hyperref capt-of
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

  
  programs.kitty.enable = true; # required for the default Hyprland config
  #wayland.windowManager.hyprland.enable = true; # enable Hyprland

  # Optional, hint Electron apps to use Wayland:
  # home.sessionVariables.NIXOS_OZONE_WL = "1";

  
    programs.zathura = {
      enable = true;
    
      # 1. Custom Plugins
      package = pkgs.zathura.override {
        plugins = [ pkgs.zathuraPkgs.zathura_pdf_mupdf ];
      };

      # 2. Behavior Options
      options = {
        font = "JetBrains Mono 10";
        selection-clipboard = "clipboard";
        recolor = true;
        recolor-keephue = true;
        sandbox = "none"; # Required if using SyncTeX forward/inverse search
      };

      # 3. Custom Mappings
      mappings = {
        "r" = "reload";
        "R" = "rotate";
        "<C-d>" = "scroll half-down";
        "<C-u>" = "scroll half-up";
      };

      # 4. Raw Config Fallback
      extraConfig = ''
                  # If an esoteric mapping syntax isn't supported by the mapping helper, 
                  # you can append it directly as raw text strings here
                  unmap f
                  '';
    };
  
  
  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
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
  ];

  imports = [
    ./config/emacs.nix
  ];

  # basic configuration of git, please change to your own
  programs.git = {
    enable = true;
    settings.user = {
      name = "raj";
      email = "rbjadav@gmail.com";
    };
  };
  
  # starship - an customizable prompt for any shell
  programs.starship = {
    enable = true;
    # custom settings
    settings = {
      add_newline = false;
      aws.disabled = true;
      gcloud.disabled = true;
      line_break.disabled = true;
    };
  };

  # alacritty - a cross-platform, GPU-accelerated terminal emulator
  programs.alacritty = {
    enable = true;
    # custom settings
    settings = {
      env.TERM = "xterm-256color";
      window.opacity = 0.9;
     # font.normal = {
     #   family = "JetBrains Mono";
     #	style = "Regular";
      #  size = 13;
      #  draw_bold_text_with_bright_colors = true;
      #};
      font.size = 14;
      scrolling.multiplier = 5;
      selection.save_to_clipboard = true;
    };
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    # TODO add your custom bashrc here
    bashrcExtra = ''
      export PATH="$PATH:$HOME/bin:$HOME/.local/bin:$HOME/go/bin"
    '';

    # set some aliases, feel free to add more or remove some
    shellAliases = {
      poff = "sudo shutdown -h now";
      msg = "echo I am using Nixos!!!";
      oned = "cd /home/raj/gentoo/home/raj/Documents/onedrive/AIIE/";
      cp = "cd /home/raj/gentoo/home/raj/Documents/onedrive/AIIE/AU_FEST/odd_2026/semester_1/computer_programming/";
    };
  };

  
  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  #home.stateVersion = "26.05";
}
