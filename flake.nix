{
  description = "A better, composable platform matrix and systems catalog dynamically derived from lib.systems";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";

    nixpkgs-lib.url = "github:Malix-Labs/nixpkgs/lib-systems-x86_64-microarch?dir=lib";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    template-nix = {
      url = "github:Malix-Labs/Template-Nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
      };
    };
  };

  nixConfig = {
    extra-experimental-features = [
      "nix-command"
      "flakes"
      "pipe-operators"
    ];
    lint-url-literals = "warn";
    log-lines = 50;
  };

  outputs =
    inputs@{
      self,
      nixpkgs-lib,
      flake-parts,
      template-nix,
      ...
    }:
    let
      inherit (nixpkgs-lib) lib;
      catalog = import ./default.nix { inherit lib; };
    in
    (flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ template-nix.flakeModules.default ];
    })
    // catalog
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
