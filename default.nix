{ pkgs ? import <nixpkgs> { } }: pkgs.callPackage ./misc/nix/stack-client.nix { }
