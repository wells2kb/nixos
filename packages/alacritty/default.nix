{ pkgs, userName, packagesPath, ... }:

{
  environment.systemPackages = [ pkgs.alacritty ];

  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/alacritty - ${userName} - - ${packagesPath}/alacritty"
  ];
}

