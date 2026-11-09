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
      tt = "cd ~/gentoo/home/raj/Documents/onedrive/AIIE/AU_FEST/odd_2026/timetable/";
      eesps = "cd /home/raj/gentoo/home/raj/Documents/onedrive/AIIE/AU_FEST/odd_2026/semester_3/eesps/";
      cp = "cd ~/gentoo/home/raj/Documents/onedrive/AIIE/AU_FEST/odd_2026/semester_1/computer_programming/";  
      pms = "cd /home/raj/gentoo/home/raj/Documents/onedrive/AIIE/General/HR/PMS_2027/";
      paper = "cd /home/raj/gentoo/home/raj/Documents/onedrive/AIIE/paper/economic_load_dispatch/";
      erp = "cd /home/raj/gentoo/home/raj/Documents/onedrive/AIIE/General/ERP/";
      pp26 = "cd ~/gentoo/home/raj/Documents/onedrive/AIIE/AU_FEST/Even_2026/semester_2/python_programming/";
      cp25 = "cd ~/gentoo/home/raj/Documents/onedrive/AIIE/AU_FEST/Odd_2025/semester_1/computer_programming/";
      d2g = "rclone copy -Pu onedrive:AIIE /home/raj/gentoo/home/raj/Documents/onedrive/AIIE";
      g2d = "rclone copy -Pu /home/raj/gentoo/home/raj/Documents/onedrive/AIIE onedrive:AIIE";
    };
  };  
}
