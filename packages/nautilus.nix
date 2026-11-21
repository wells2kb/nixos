{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.nautilus ];

  xdg.portal.config = {
    niri = {
      "org.freedesktop.impl.portal.FileChooser" = "nautilus";
    };
  };
}

