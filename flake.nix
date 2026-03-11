{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  };
  outputs = { self, nixpkgs, ... }@inputs: {
    packages.x86_64-linux = let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in rec {
      mah-jong = pkgs.callPackage ./package.nix {};
      mah-jong-docker = (import ./docker-image.nix) pkgs mah-jong;
      default = mah-jong;
    };
  };
}
