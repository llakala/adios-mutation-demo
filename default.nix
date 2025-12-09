{ sources ? import ./npins, pkgs ? import sources.nixpkgs {} }:
let
  adios = import "${sources.adios}/adios";

  root = {
    name = "root";
    modules = adios.lib.importModules ./modules;
  };

  tree = (adios root).eval {
    options = {
      "/nixpkgs" = {
        inherit pkgs;
      };
    };
  };
in
  tree.root.modules
