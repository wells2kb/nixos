{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.waybar ];

  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/waybar - - - - ${./.}"
  ];
}

