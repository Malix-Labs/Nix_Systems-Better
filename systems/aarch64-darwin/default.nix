{ lib }:
lib.filter (s: lib.hasPrefix "aarch64" s) lib.systems.doubles.darwin
