{ lib }:
let
  # Leaf and aggregate system sets imported from bottom-up hierarchy:
  defaultSystems = import ./systems/default { inherit lib; };
  defaultLinux = import ./systems/default-linux { inherit lib; };
  defaultDarwin = import ./systems/default-darwin { inherit lib; };
  empty = import ./systems/empty { inherit lib; };

  tier = import ./systems/tier { inherit lib; };
  native = import ./systems/native { inherit lib; };
  microarch = import ./systems/microarch { inherit lib; };

  x86_64-linux = import ./systems/x86_64-linux { inherit lib; };
  aarch64-linux = import ./systems/aarch64-linux { inherit lib; };
  aarch64-darwin = import ./systems/aarch64-darwin { inherit lib; };
  x86_64-darwin = import ./systems/x86_64-darwin { inherit lib; };
  riscv64-linux = import ./systems/riscv64-linux { inherit lib; };
in
{
  # Drop-in compatibility with github:nix-systems/default:
  systems = defaultSystems;
  default = defaultSystems;

  # Sub-aggregates:
  inherit
    tier
    native
    microarch
    empty
    ;

  # Standard nix-systems catalog parity:
  "default-linux" = defaultLinux;
  "default-darwin" = defaultDarwin;

  # Direct tier shortcuts:
  inherit (tier) tier1 tier2 tier3;

  # Single platform lists (as in nix-systems/x86_64-linux, etc.):
  inherit
    x86_64-linux
    aarch64-linux
    aarch64-darwin
    x86_64-darwin
    riscv64-linux
    ;
}
