{ lib }:
let
  linuxKernel = lib.systems.parse.kernels.linux.name;
  cpu = lib.systems.parse.cpuTypes."x86_64-v4".name;
in
[ "${cpu}-${linuxKernel}" ]
