{
  self,
  inputs,
  ...
}: {
  flake.homeModules.oh-my-posh = {
    pkgs,
    config,
    ...
  }: let
  in {
    programs.oh-my-posh = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        blocks = [
          {
            type = "prompt";
            newline = true;
            alignment = "left";
            segments = [
              {
                type = "session";
                background = "0";
                foreground = "default";
                style = "plain";
                template = " {{ .UserName }}@{{ .HostName }} ";
              }
              {
                type = "path";
                background = "darkGray";
                foreground = "default";
                style = "plain";
                properties.style = "full";
                template = " {{ .Path }} ";
              }
              # {
              #   type = "executiontime";
              #   background = "gray";
              #   foreground = "default";
              #   style = "plain";
              #   template = " {{ .FormattedMs }} ";
              #   options = {
              #     threshold = 500;
              #     style = "austin";
              #     always_enabled = false;
              #   };
              # }
              {
                type = "git";
                background = "white";
                foreground = "black";
                template = "{{ .UpstreamIcon }} {{ .HEAD }}{{if .BranchStatus }} {{ .BranchStatus }}{{ end }}{{ if .Working.Changed }}  {{ .Working.String }}{{ end }}{{ if and (.Working.Changed) (.Staging.Changed) }} |{{ end }}{{ if .Staging.Changed }}  {{ .Staging.String }}{{ end }}{{ if gt .StashCount 0 }}  {{ .StashCount }}{{ end }} ";
                options = {
                  fetch_status = true;
                  fetch_push_status = true;
                };
              }
            ];
          }
          {
            type = "prompt";
            newline = true;
            alignment = "left";
            segments = [
              {
                type = "os";
                style = "plain";
                foreground_templates = [
                  "{{if ne .Code 0}}red{{end}}"
                  "{{if eq .Code 0}}default{{end}}"
                ];
                background = "transparent";
                template = "{{ .Icon }}  ";
              }
            ];
          }
        ];
      };
    };
  };
}
