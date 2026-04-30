{
  description =
    "A Nix package for TransIP's STACK, a fork of OwnCloud.";

  inputs = { nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable"; };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" ];

      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in {
      packages = forAllSystems (system:
        let
          pkgs = (import nixpkgs { inherit system; });
          stack-client = pkgs.callPackage misc/nix/stack-client.nix { };
        in {
          inherit stack-client;
          default = stack-client;
          devShell = pkgs.mkShell { inputsFrom = [ stack-client ]; };
        });
    };
}
