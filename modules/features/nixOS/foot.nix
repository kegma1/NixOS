
{
  lib,
  self,
  inputs,
  ...
}: {
  flake.homeModules.foot = {pkgs, ...}: {
    programs.foot = {
      enable = true;
      settings = {
        main = {
          include = "~/.config/foot/foot-colors.ini";
          dpi-aware = "yes";
          font = "ComicShannsMono Nerd Font:size=15";
          shell = lib.getExe pkgs.zsh;

        };
        mouse = {
          hide-when-typing = "yes";
        };
      };
    };
  };
}
