let
  flake = import ./flake.nix;
  libFlake = builtins.getFlake "github:Malix-Labs/nixpkgs/lib-systems-x86_64-microarch?dir=lib";
  outputs = flake.outputs {
    self = outputs;
    nixpkgs-lib = libFlake;
  };
in
outputs
