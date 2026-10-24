{config, pkgs, ...}:

{
  programs.swaylock = {
    enable = true;
    settings = {
      image = "/home/raj/wallpaper/nix-dark-gray.png";
      scaling = "fill";
      color = "403952";
      font-size = 30;
      indicator-idle-visible = false;
      indicator-radius = 100;
      line-color = "F5EDED";
      show-failed-attempts = true;
    };
  };

  services.swayidle =
    let
      # Lock command
      lock = "${pkgs.swaylock}/bin/swaylock --daemonize";
      # TODO: modify "display" function based on your window manager
      # Sway
      # display = status: "${pkgs.sway}/bin/swaymsg 'output * power ${status}'";
      # Hyprland
      # display = status: "hyprctl dispatch dpms ${status}";
      # Niri
      display = status: "${pkgs.niri}/bin/niri msg action power-${status}-monitors";
    in
      {
        enable = true;
        timeouts = [
          {
            timeout = 180;
            command = display "off";
            resumeCommand = display "on";
          }
          {
            timeout = 600; # in seconds
            command = "${pkgs.libnotify}/bin/notify-send 'Locking in 5 seconds' -t 5000";
          }
          {
            timeout = 620;
            command = lock;
          }
          {
            timeout = 650;
            command = display "off";
            resumeCommand = display "on";
          }
          {
            timeout = 900;
            command = "${pkgs.systemd}/bin/systemctl suspend";
          }
        ];
        events = [
          {
            event = "before-sleep";
            # adding duplicated entries for the same event may not work
            command = (display "off") + "; " + lock;
          }
          {
            event = "after-resume";
            command = display "on";
          }
          {
            event = "lock";
            command = (display "off") + "; " + lock;
          }
          {
            event = "unlock";
            command = display "on";
          }
        ];
      };
}
