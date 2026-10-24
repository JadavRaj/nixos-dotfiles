{config, pkgs, ...}:

{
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
}
