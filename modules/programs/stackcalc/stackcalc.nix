{
  ...
}: {
    perSystem = { pkgs, ... }: {
      packages.stackcalc = pkgs.callPackage ./_default.nix { };
    };
}
