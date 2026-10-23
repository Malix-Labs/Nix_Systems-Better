{ lib }:
lib.filter (s: lib.hasPrefix "x86_64" s) lib.systems.doubles.linux
