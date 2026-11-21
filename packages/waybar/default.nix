{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.waybar ];

  systemd.tmpfiles.rules = [
    "D /home/${userName}/.config/waybar - ${userName}"
    "L+ /home/${userName}/.config/waybar/config.json - ${userName} - - ${./config.json}"
    "L+ /home/${userName}/.config/waybar/style.css - ${userName} - - ${./style.css}"
  ];
}

