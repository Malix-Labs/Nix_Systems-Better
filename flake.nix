{
  description = "A better, composable platform matrix and systems catalog dynamically derived from lib.systems";

  inputs = {
    nixpkgs-lib.url = "github:Malix-Labs/nixpkgs/lib-systems-x86_64-microarch?dir=lib";
  };

  outputs =
    { self, nixpkgs-lib }:
    let
      inherit (nixpkgs-lib) lib;
      catalog = import ./default.nix { inherit lib; };
    in
    catalog
    // {
      inherit lib;
      flakeModule = self.flakeModules.default;
      flakeModules = {
        default = {
          systems = catalog.default;
        };
        tier1 = {
          systems = catalog.tier1;
        };
        tier2 = {
          systems = catalog.tier2;
        };
        tier3 = {
          systems = catalog.tier3;
        };
        linux = {
          systems = catalog.native.linux;
        };
        darwin = {
          systems = catalog.native.darwin;
        };
        microarch = {
          systems = catalog.microarch.x86_64;
        };
      };
    };
}
