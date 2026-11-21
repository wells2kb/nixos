{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.alacritty ];

  systemd.tmpfiles.rules = [
    "D /home/${userName}/.config/alacritty - ${userName}"
    "L+ /home/${userName}/.config/alacritty/alacritty.toml - ${userName} - - ${./alacritty.toml}"
  ];
}

