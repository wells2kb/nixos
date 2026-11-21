{ ... }:

{
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          main = {
            "q" = "b";
            "w" = "l";
            "e" = "d";
            "r" = "c";
            "t" = "v";

            "y" = "j";
            "u" = "f";
            "i" = "o";
            "o" = "u";
            "p" = ";";


            "a" = "n";
            "s" = "r";
            "d" = "overloadt(window, t, 250)";
            "f" = "overloadt(nav, s, 250)";
            "g" = "g";

            "h" = "y";
            "j" = "h";
            "k" = "a";
            "l" = "e";
            ";" = "i";


            "z" = "x";
            "x" = "q";
            "c" = "m";
            "v" = "w";
            "b" = "z";

            "n" = "k";
            "m" = "p";
            "," = ",";
            "." = ".";
            "/" = "/";
          };

          nav = {
            "j" = "left";
            "k" = "down";
            "l" = "up";
            ";" = "right";
          };

          window = {
            "j" = "M-left";
            "k" = "M-down";
            "l" = "M-up";
            ";" = "M-right";
          };
        };
      };
    };
  };
}
