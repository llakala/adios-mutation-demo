_: {
  name = "hello";

  inputs = {
    nixpkgs.path = "/nixpkgs";
  };

  mutations = {
    # This is typechecked with the option's `mutator.type`
    "/environment".systemPackages = { inputs }: [ inputs.nixpkgs.pkgs.hello ];
  };
}
