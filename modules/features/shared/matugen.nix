{
  inputs,
  self,
  ...
}: {
  flake.homeModules.matugen = {pkgs, ...}: {

    xdg.configFile."matugen/config.toml".source = ../../../config.toml;
    xdg.configFile."matugen/post-hook-scripts/gtk-themes-reload.sh".source = ../../../gtk-themes-reload.sh;

    home.file.".librewolf/Kennet/chrome/websites" = {source = ../../../templates/websites; recursive = true;};
    home.packages = [
      pkgs.matugen
      pkgs.pywalfox-native
    ];
  };
}
