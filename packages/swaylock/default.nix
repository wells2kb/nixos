{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.swaylock ];

  security.pam.services.swaylock = {};

  systemd.tmpfiles.rules = [
    "D /home/${userName}/.config/swaylock - ${userName}"
    "L+ /home/${userName}/.config/swaylock/config - ${userName} - - ${./config}"
  ];
}
