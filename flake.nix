{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    helium.url = "github:schembriaiden/helium-browser-nix-flake";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      userName = "kaleb";
      configPath = "/etc/nixos";
    in
    {
      nixosConfigurations."${userName}" = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; inherit userName; inherit configPath; };
        modules = [
          ./configuration.nix
          ({ config, pkgs, ... }: {
            nixpkgs.overlays = [
              inputs.helium.overlays.default
            ];
          })
        ];
      };
    };
}
