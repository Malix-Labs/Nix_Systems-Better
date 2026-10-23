{ lib }:
let
  tier1 = import ../tier/1 { inherit lib; };
  darwin = import ../native/darwin { inherit lib; };
in
lib.unique (tier1 ++ darwin)
