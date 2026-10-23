{ lib }:
let
  v1 = import ./v1 { inherit lib; };
  v2 = import ./v2 { inherit lib; };
  v3 = import ./v3 { inherit lib; };
  v4 = import ./v4 { inherit lib; };
  x86_64 = import ./x86_64 { inherit lib; };
in
{
  systems = x86_64;
  default = x86_64;
  inherit
    v1
    v2
    v3
    v4
    x86_64
    ;
}
