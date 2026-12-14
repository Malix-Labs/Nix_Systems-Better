{ lib }:
let
  inherit (lib.systems.doubles) freebsd openbsd netbsd;
in
lib.intersectLists lib.systems.flakeExposed (freebsd ++ openbsd ++ netbsd)
