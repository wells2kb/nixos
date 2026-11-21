{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.podman ];


  systemd.tmpfiles.rules = [
    "D /home/${userName}/.config/containers - ${userName}"
    "L+ /home/${userName}/.config/containers/policy.json - ${userName} - - ${./policy.json}"
  ];
}

