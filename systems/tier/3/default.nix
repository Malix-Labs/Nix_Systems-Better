{ lib }:
let
  inherit (lib.systems) flakeExposed;
  tier1 = import ../1 { inherit lib; };
  tier2 = import ../2 { inherit lib; };
in
lib.subtractLists (tier1 ++ tier2) flakeExposed
