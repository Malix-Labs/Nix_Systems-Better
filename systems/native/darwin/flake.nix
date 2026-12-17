{
  inputs.root.url = "path:../../..";
  outputs =
    { root, ... }:
    let
      systems = import ./default.nix { inherit (root) lib; };
    in
    {
      inherit systems;
      default = systems;
    };
}
