{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.neovim ];

  systemd.tmpfiles.rules = [
    "L+ /home/${userName}/.config/nvim - ${userName} - - ${./.}"
  ];
}
