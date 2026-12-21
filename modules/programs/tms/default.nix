{
  ...
}: {
  flake.homeModules.tms = {
    config,
    lib,
    pkgs,
    ...
  }: let
    cfg = config.programs.tms;
    tms = pkgs.writeShellApplication {
      name = "tms";
      text = builtins.readFile ./tms.sh;
    };
  in {
    options.programs.tms = {
      enable = lib.mkEnableOption "tms";
    };

    config = lib.mkIf cfg.enable {
      home.packages = [tms];
    };
  };
}
