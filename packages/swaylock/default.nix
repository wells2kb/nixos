{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.swaylock ];

  security.pam.services.swaylock = {};

  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/swaylock - ${userName} - - ${./.}"
  ];
}
