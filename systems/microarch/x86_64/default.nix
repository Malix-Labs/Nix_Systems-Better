{ lib }:
let
  v1 = import ../v1 { inherit lib; };
  v2 = import ../v2 { inherit lib; };
  v3 = import ../v3 { inherit lib; };
  v4 = import ../v4 { inherit lib; };
in
v1 ++ v2 ++ v3 ++ v4
