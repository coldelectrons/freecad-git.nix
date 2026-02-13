{
  description = "Hades Saves Extractor";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    freecad-src = {
      type = "git";
      url = "https://github.com/FreeCAD/FreeCAD";
      flake = false;
      submodules = true;
    };
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    freecad-src,
  }:
    flake-utils.lib.eachDefaultSystem ( system:
    let
        pkgs = import nixpkgs { inherit system; };
        # lib = pkgs.lib;
    in {
      packages = rec {
        freecad = pkgs.callPackage ./package.nix { freecad-src = freecad-src; };
        default = freecad;
      };
      # devShells.default = packages.default.shell;
      formatter = pkgs.alejandra;
    });
}
