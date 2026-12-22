{
  lib,
  inputs,
  self,
  ...
}: {
  flake.homeModules.cli = {pkgs, self', ...}: let
    selfpkgs = self.packages."${pkgs.stdenv.hostPlatform.system}";
  in {
    imports = [
      self.homeModules.helix
      self.homeModules.tmux
      self.homeModules.zsh
    ];
   
    home.packages = [
      pkgs.chafa
      pkgs.htop
      pkgs.tree
      pkgs.lazygit
      pkgs.wget
      pkgs.btop
      pkgs.ffmpeg
      pkgs.yt-dlp
      pkgs.fzf
      pkgs.bat
      pkgs.zip
      pkgs.unzip
      pkgs.file
      pkgs.rsync
      pkgs.rsyncy
      pkgs.sshfs
      pkgs.ripgrep
      pkgs.texlab
      pkgs.dysk

      # programming shii, burde enten være en egen modul eller lag til i devshells egentlig
      pkgs.clang-tools
      pkgs.bear

      # podman/docker shit
      pkgs.dive
      pkgs.podman-desktop
      pkgs.podman-compose

      selfpkgs.myGit
      selfpkgs.myFastfetch
      selfpkgs.tatr
      selfpkgs.stackcalc
    ];

    programs.nnn = {
      enable = true;
      enableZshIntegration = true;
      package = pkgs.nnn.override { withNerdIcons = true; };
      quitcd = true;
      
      bookmarks = {
        d = "~/Documents";
        D = "~/Downloads";
        p = "~/Pictures";
        v = "~/Videos";
        P = "~/Projekts";
      };
      
    };

    programs.nix-your-shell = {
      enable = true;
      enableZshIntegration = true;
      nix-output-monitor.enable = true;
    };

    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.eza = {
      enable = true;
      enableZshIntegration = true;
      icons = "auto";
      git = true;
    };
  };
}
