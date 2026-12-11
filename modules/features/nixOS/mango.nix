{
  lib,
  self,
  inputs,
  ...
}: {
  flake.homeModules.mango = {
    pkgs,
    config,
    ...
  }: {
      imports =  [
        inputs.mangowm.hmModules.mango
      ];

      wayland.windowManager.mango= {
        enable = true;
        systemd.enable = true;
        autostart_sh = ''
            noctalia &
          '';
        settings = {
          bind = [
            "SUPER,r,reload_config" 
            "SUPER,s,spawn,noctalia msg panel-toggle launcher"
            "SUPER,Return,spawn,${lib.getExe pkgs.kitty}"
          ];
        };
      };
  };

  flake.nixosModules.mango = {
    programs.mango.enable = true;
  };
}
