{ lib }:
lib.filter (s: lib.hasPrefix "riscv64" s) lib.systems.doubles.linux
