{ lib }:
let
  linuxKernel = lib.systems.parse.kernels.linux.name;
  cpu = lib.systems.parse.cpuTypes."x86_64-v1".name;
in
[ "${cpu}-${linuxKernel}" ]
