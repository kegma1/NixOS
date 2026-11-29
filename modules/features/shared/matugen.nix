{
  inputs,
  self,
  ...
}: {
  flake.homeModules.matugen = {pkgs, ...}: {
    imports = with self.homeModules; [
      gtk
    ];

    xdg.configFile."matugen/config.toml".source = ../../../config.toml;
    xdg.configFile."matugen/post-hook-scripts/gtk-themes-reload.sh".source = ../../../gtk-themes-reload.sh;
    home.packages = [pkgs.matugen];
  };
}
