{
  inputs,
  self,
  ...
}: {
  flake.homeModules.gtk = {pkgs, ...}: {
    gtk = {
      enable = true;
      gtk4.extraCss = "@import 'colors.css';";
      gtk3.extraCss = "@import 'colors.css';";
    };
  };
}
