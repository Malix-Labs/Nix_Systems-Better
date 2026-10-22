{
  description = "A better, composable platform matrix and systems catalog dynamically derived from lib.systems";

  inputs = {
    nixpkgs-lib.url = "github:Malix-Labs/nixpkgs/lib-systems-x86_64-microarch?dir=lib";
  };

  outputs =
    { self, nixpkgs-lib }:
    import ./default.nix {
      inherit (nixpkgs-lib) lib;
    };
}
