{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.alacritty ];

  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/alacritty - ${userName} - - ${./.}"
  ];
}

