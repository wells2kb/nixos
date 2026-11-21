{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    helium.url = "github:schembriaiden/helium-browser-nix-flake";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      userName = "kaleb";
    in
    {
      nixosConfigurations."${userName}" = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; inherit userName; };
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
