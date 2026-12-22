{
  ...
}: {
    perSystem = { pkgs, ... }: {
      packages.tatr = pkgs.callPackage ./_default.nix { };
    };

    flake.overlays.tatr = final: prev: {
      tatr = final.callPackage ./_default.nix { };
    };
}
