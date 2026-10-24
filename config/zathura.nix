{config, pkgs, ...}:

{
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
}
