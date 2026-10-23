# Nix: Systems Better

Externally extensible flake systems for microarchitecture levels and tiered platforms.

An implementation of [nix-systems/nix-systems#16](https://github.com/nix-systems/nix-systems/issues/16) for [nix-systems](https://github.com/nix-systems) providing 100% ecosystem compatibility with zero hardcoding.

## Features

- **Zero Hardcoding**: Dynamically derived from `lib.systems.flakeExposed`, `lib.systems.doubles`, and `lib.systems.parse`.
- **Microarchitecture Levels**: First-class support for `x86_64-v1`, `v2`, `v3`, and `v4`.
- **Ecosystem Compatibility**: Drop-in compatible with standard `nix-systems` consumer conventions (`systems.systems`, `default`, `flake-utils`, and `flake-parts`).
- **Bottom-Up Architecture**: Every directory under `systems/` is both a pure Nix expression (`default.nix`) and a standalone flake (`flake.nix`).

## Usage

### As a flake input override

Override `inputs.systems.url` with any sub-directory using `?dir=systems/...`:

```nix
# Use x86-64 microarchitecture v3
inputs.systems.url = "github:Malix-Labs/nix_systems-better?dir=systems/microarch/v3";

# Or Tier 1 platforms
inputs.systems.url = "github:Malix-Labs/nix_systems-better?dir=systems/tier/1";

# Or native Linux platforms
inputs.systems.url = "github:Malix-Labs/nix_systems-better?dir=systems/native/linux";

# Or single platforms (drop-in replacement for nix-systems/x86_64-linux)
inputs.systems.url = "github:Malix-Labs/nix_systems-better?dir=systems/x86_64-linux";
```

### With `flake-parts`

`nix_systems-better` provides first-class `flakeModules`:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:Malix-Labs/nix_systems-better";
  };

  outputs = inputs@{ flake-parts, systems, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        # Choose any provided module: default, tier1, tier2, tier3, linux, darwin, microarch
        systems.flakeModules.microarch
      ];
      perSystem = { config, self', inputs', pkgs, system, ... }: {
        # Evaluates across: [ "x86_64-v1-linux" "x86_64-v2-linux" "x86_64-v3-linux" "x86_64-v4-linux" ]
      };
    };
}
```

### Without flakes

Import `default.nix` with `{ lib }` from your `nixpkgs`:

```nix
let
  systemsBetter = import nix_systems-better { inherit (pkgs) lib; };
in
systemsBetter.microarch.v3
# => [ "x86_64-v3-linux" ]
```

## Directory Hierarchy & Available Paths

| Path | Systems Exposed | Description |
| :--- | :--- | :--- |
| `systems/default` | `x86_64-linux`, `aarch64-linux`, `aarch64-darwin` | Drop-in for `nix-systems/default` |
| `systems/default-linux` | `x86_64-linux`, `aarch64-linux` | Drop-in for `nix-systems/default-linux` |
| `systems/default-darwin` | `aarch64-darwin`, `x86_64-darwin` | Drop-in for `nix-systems/default-darwin` |
| `systems/empty` | `[ ]` | Drop-in for `nix-systems/empty` |
| `systems/tier/1` | `x86_64-linux`, `aarch64-linux` | RFC 46 Tier 1 |
| `systems/tier/2` | `i686-linux`, `aarch64-darwin` | RFC 46 Tier 2 |
| `systems/tier/3` | `armv6l-linux`, `armv7l-linux`, `powerpc64le-linux`, `riscv64-linux`, `x86_64-freebsd` | RFC 46 Tier 3 |
| `systems/native/linux` | All `flakeExposed` Linux systems | Native Linux build hosts |
| `systems/native/darwin` | All `flakeExposed` Darwin systems | Native macOS build hosts |
| `systems/native/bsd` | All `flakeExposed` BSD systems | Native BSD build hosts |
| `systems/microarch/v1` | `x86_64-v1-linux` | Baseline x86-64 |
| `systems/microarch/v2` | `x86_64-v2-linux` | Nehalem / Jaguar+ |
| `systems/microarch/v3` | `x86_64-v3-linux` | Haswell / Excavator+ (AVX2/FMA) |
| `systems/microarch/v4` | `x86_64-v4-linux` | Skylake-X / Zen 4+ (AVX-512) |
| `systems/microarch/x86_64` | `v1` .. `v4` | All x86-64 microarchitectures |
| `systems/x86_64-linux` | `x86_64-linux` | Single platform |
| `systems/aarch64-linux` | `aarch64-linux` | Single platform |
| `systems/aarch64-darwin` | `aarch64-darwin` | Single platform |
| `systems/x86_64-darwin` | `x86_64-darwin` | Single platform |
| `systems/riscv64-linux` | `riscv64-linux` | Single platform |

## License

GNU Lesser General Public License v3.0 or later ([LGPL-3.0-or-later](../LICENSE.md)).
