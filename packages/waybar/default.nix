{ pkgs, userName, packagesPath, ... }:

{
  environment.systemPackages = [ pkgs.waybar ];

  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/waybar - - - - ${packagesPath}/waybar"
  ];
}

