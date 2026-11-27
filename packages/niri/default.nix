{ pkgs, userName, packagesPath, ... }:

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
    "L+ /home/${userName}/.config/niri - ${userName} - - ${packagesPath}/niri"
  ];
}
