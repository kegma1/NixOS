{
  ...
}: {
    perSystem = { pkgs, ... }: {
      packages.tatr = pkgs.callPackage ./_default.nix { };
    };
}
