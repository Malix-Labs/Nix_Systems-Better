{ lib }:
let
  inherit (lib.systems) doubles;
  x86_64Darwin = (lib.systems.elaborate "x86_64-darwin").system;
in
lib.unique (doubles.darwin ++ [ x86_64Darwin ])
