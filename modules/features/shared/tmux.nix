
{
  inputs,
  self,
  ...
}: {
  flake.homeModules.tmux = {pkgs, ...}: {
    programs.tmux = {
      enable = true;
      clock24 = true;
      baseIndex = 1;
      mouse = true;
      shell = "${pkgs.zsh}/bin/zsh";
      terminal = "tmux-256color";
      prefix = "C-space";
      keyMode = "vi";
      disableConfirmationPrompt = true;
      extraConfig = ''
        set -as terminal-features ",*:RGB"

        # Set color defaults
        set -g status-bg                          "#130d07"
        set -gq @thm_bar_bg                       "#130d07"

        set -gq @thm_bg                           "#19120c"
        set -gq @thm_fg                           "#eee0d5"
        set -gq @thm_primary                      "#fcb974"
        set -gq @thm_inverse_primary              "#855318"
        set -gq @thm_secondary                    "#ff00ff"
        set -gq @thm_tertiary                     "#ff00ff"
        set -gq @thm_surface_low                  "#211a14"
        set -gq @thm_surface                      "#261e18"
        set -gq @thm_surface_variant              "#302921"
        set -gq @thm_outline                      "#50453a"
        set -gq @thm_text_variant                 "#d5c3b5"

        set -gq @thm_error                        "#ff0000"
        set -gq @thm_on_error                     "#ff0000"

        set -g status-style                       "bg=#{@thm_bg},fg=#{@thm_fg}"
        set -g window-active-style                "bg=#{@thm_bg},fg=#{@thm_fg}"

        # Source matugen after setting defaults
        source-file ~/.config/tmux/generated.conf

        set -g set-clipboard on

        unbind %
        unbind '"'
        bind | split-window -h -c "#{pane_current_path}"
        bind - split-window -v -c "#{pane_current_path}"

        unbind r
        bind r source-file $HOME/.config/tmux/tmux.conf

        bind h select-pane -L
        bind j select-pane -D
        bind k select-pane -U
        bind l select-pane -R

        bind -n M-h select-pane -L
        bind -n M-j select-pane -D
        bind -n M-k select-pane -U
        bind -n M-l select-pane -R
      

        bind -n M-1 select-window -t 1
        bind -n M-2 select-window -t 2
        bind -n M-2 select-window -t 2
        bind -n M-3 select-window -t 3
        bind -n M-4 select-window -t 4
        bind -n M-5 select-window -t 5
        bind -n M-6 select-window -t 6
        bind -n M-7 select-window -t 7
        bind -n M-8 select-window -t 8
        bind -n M-9 select-window -t 9

        bind -n M-n next-window 
        bind -n M-p previous-window 

        set -g status "on"
        set -g status-justify "left"
        set -g status-left-length "100"
        set -g status-right-length "100"
        
        set -g status-right "#[fg=#{@thm_primary},bg=#{@thm_bg},nobold,nounderscore,noitalics]#[fg=#{@thm_bg},bg=#{@thm_primary},nobold,nounderscore,noitalics]  #[fg=#{@thm_fg},bg=#{@thm_surface}] #W #{?client_prefix,#[bg=colour1],#[bg=colour7]}#[fg=#{@thm_bg}]  #[fg=#{@thm_fg},bg=#{@thm_surface}] #S "
        # set -g status-left "#[bg=black] #[bg=red] #[bg=green] #[bg=yellow] #[bg=blue] #[bg=magenta] #[bg=cyan] #[bg=white] "
        set -g status-left ""
       '';
    };
  };
}
