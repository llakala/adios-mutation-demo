{ sources ? import ./npins, pkgs ? import sources.nixpkgs {} }:

let
  modules = import ./default.nix { inherit sources pkgs; };
  myPackages = modules.environment.args.options.systemPackages;
in
pkgs.mkShell {
  packages = myPackages;
}
