{ adios }:
let
  inherit (adios) types;
in
{
  inputs = {
    nixpkgs.path = "/nixpkgs";
  };

  # This sets the default mutators for the current module. These can be overriden
  # in the eval stage if you'd prefer
  mutators = [ "/git" "/hello" ];

  options = {
    systemPackages = {
      type = types.listOf types.derivation; # The output type expected from `mergeFunc`
      mutable = true;
      mutator = {
        type = types.listOf types.derivation; # the type that each mutator must return
        mergeFunc =
          { mutators }: builtins.foldl' (acc: mutator: acc ++ mutator) [ ] (builtins.attrValues mutators);
      };
    };
  };
}
