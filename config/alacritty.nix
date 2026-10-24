{config, pkgs, ...}:

{  
  programs.alacritty = {
    enable = true;
    # custom settings
    settings = {
      env.TERM = "xterm-256color";
      window.opacity = 0.9;      
      font.size = 14;
      scrolling.multiplier = 5;
      selection.save_to_clipboard = true;
    };
  };
}
