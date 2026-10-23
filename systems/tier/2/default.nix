{ lib }:
let
  inherit (lib.systems) doubles flakeExposed;
in
lib.intersectLists flakeExposed (doubles.i686 ++ doubles.darwin)
