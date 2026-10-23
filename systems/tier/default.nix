{ lib }:
let
  tier1 = import ./1 { inherit lib; };
  tier2 = import ./2 { inherit lib; };
  tier3 = import ./3 { inherit lib; };
  all = tier1 ++ tier2 ++ tier3;
in
{
  systems = all;
  default = all;
  "1" = tier1;
  "2" = tier2;
  "3" = tier3;
  inherit tier1 tier2 tier3;
}
