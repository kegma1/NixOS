{
  inputs,
  ...
}: {
    perSystem = { system, ... }: {
      packages.stackcalc = inputs.stackcalc.packages.${system}.default;
    };
}
