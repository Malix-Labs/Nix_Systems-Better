{
  inputs.root.url = "path:../..";
  outputs =
    { root, ... }:
    let
      catalog = import ./default.nix { inherit (root) lib; };
    in
    catalog
    // {
      systems = catalog.default;
    };
}
