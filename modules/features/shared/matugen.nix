
{
  inputs,
  self,
  ...
}: {
  flake.homeModules.matugen = {pkgs, ...}: {
    xdg.configFile."matugen/config.toml".source = ../../../config.toml;
    home.packages = [pkgs.matugen];
  };
}
