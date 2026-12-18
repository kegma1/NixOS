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
        # blur = {
        #     passes = 3;
        #     offset = 3.0;
        #     noise = 0.02;
        #     saturation = 1.5;
        # };
        settings = {
          # Window effects
          blur = 1;
          blur_optimized = 1;
          blur_params = {
            radius = 5;
            num_passes = 3;
          };
          border_radius = 0;
          focused_opacity = 1.0;
        
          # Animations - use underscores for multi-part keys
          animations = 1;
          animation_type_open = "slide";
          animation_type_close = "slide";
          animation_duration_open = 400;
          animation_duration_close = 800;
        
          # Or use nested attrs (will be flattened with underscores)
          animation_curve = {
            open = "0.46,1.0,0.29,1";
            close = "0.08,0.92,0,1";
          };
        
          # Use lists for duplicate keys like bind and tag_rule
          bind = [
            "SUPER,r,reload_config"
            "SUPER,Return,spawn,foot"
          ];
        
          tag_rule = [
            "id:1,layout_name:tile"
            "id:2,layout_name:scroller"
          ];
        };
      };
  };

  flake.nixosModules.mango = {
    programs.mango.enable = true;
  };
}
