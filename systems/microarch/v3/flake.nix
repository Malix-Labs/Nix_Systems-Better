{
  inputs.root.url = "path:../../..";
  outputs =
    { self, root }:
    let
      systems = import ./default.nix { inherit (root) lib; };
    in
    {
      inherit systems;
      default = systems;
    };
}
