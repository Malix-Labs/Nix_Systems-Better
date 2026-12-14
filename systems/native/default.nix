{ lib }:
let
  linux = import ./linux { inherit lib; };
  darwin = import ./darwin { inherit lib; };
  bsd = import ./bsd { inherit lib; };
  all = lib.systems.flakeExposed;
in
{
  systems = all;
  default = all;
  inherit
    linux
    darwin
    bsd
    all
    ;
}
