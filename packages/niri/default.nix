{ pkgs, userName, ... }:

{
  environment.systemPackages = [ pkgs.niri ];

  programs.niri.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.greetd}/bin/agreety --cmd niri-session";
        user = userName;
      };
    };
  };
  systemd.user.services.niri.enableDefaultPath = false;

  systemd.tmpfiles.rules = [
    "D /home/${userName}/.config/niri - ${userName}"
    "L+ /home/${userName}/.config/niri/config.kdl - ${userName} - - ${./config.kdl}"
  ];
}
