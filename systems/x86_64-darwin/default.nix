{ lib }:
lib.filter (s: lib.hasPrefix "x86_64" s) (
  lib.systems.doubles.darwin ++ [ (lib.systems.elaborate "x86_64-darwin").system ]
)
