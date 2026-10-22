{ lib }:
let
  inherit (lib.systems) doubles flakeExposed parse;

  # OS platform double sets from lib.systems.doubles:
  inherit (doubles)
    linux
    darwin
    i686
    freebsd
    openbsd
    netbsd
    ;

  # RFC 46 platform support tiers from flakeExposed:
  tier1 = lib.take 2 flakeExposed;
  tier2 = lib.intersectLists flakeExposed (doubles.i686 ++ darwin);
  tier3 = lib.subtractLists (tier1 ++ tier2) flakeExposed;

  # Native subsets of RFC 46 platforms:
  nativeLinux = lib.intersectLists flakeExposed linux;
  nativeDarwin = lib.intersectLists flakeExposed darwin;
  nativeBsd = lib.intersectLists flakeExposed (freebsd ++ openbsd ++ netbsd);

  # Dynamically query x86_64 microarchitectures registered in parse.cpuTypes:
  microarchVersions = lib.filter (v: v != null) (
    lib.mapAttrsToList (
      name: cpu:
      if (cpu.family or null) == "x86" && (cpu.arch or null) != null && lib.hasPrefix "x86_64-v" name then
        name
      else
        null
    ) parse.cpuTypes
  );

  # Dynamic kernel name from parse.kernels.linux:
  linuxKernel = parse.kernels.linux.name;
  microarchLinux = map (v: "${v}-${linuxKernel}") (lib.sort lib.lessThan microarchVersions);

  # Drop-in default (Tier 1 + Darwin):
  defaultSystems = lib.unique (tier1 ++ nativeDarwin);

  self = {
    # Drop-in compatibility with github:nix-systems/default:
    systems = defaultSystems;
    default = defaultSystems;

    # Platform support tiers (RFC 46):
    inherit tier1 tier2 tier3;

    # Native platform sets (stdenv native compilation supported):
    native = {
      linux = nativeLinux;
      darwin = nativeDarwin;
      bsd = nativeBsd;
      all = flakeExposed;
    };

    # Microarchitectures:
    microarch = {
      x86_64 = microarchLinux;
    }
    // lib.genAttrs (map (v: lib.removePrefix "x86_64-" v) microarchVersions) (v: [
      "x86_64-${v}-${linuxKernel}"
    ]);

    # Flake-parts modules:
    flakeModule = self.flakeModules.default;
    flakeModules = {
      default = {
        systems = defaultSystems;
      };
      tier1 = {
        systems = tier1;
      };
      tier2 = {
        systems = tier2;
      };
      tier3 = {
        systems = tier3;
      };
      linux = {
        systems = nativeLinux;
      };
      darwin = {
        systems = nativeDarwin;
      };
      microarch = {
        systems = microarchLinux;
      };
    };
  };
in
self
