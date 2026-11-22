{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.podman ];


  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/containers - ${userName} - - ${./.}"
  ];
}

