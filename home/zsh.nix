{
  config,
  pkgs,
  ...
}: {
  programs.carapace = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 100000;
      save = 100000;
      append = true;
      path = "${config.home.homeDirectory}/.histfile";
    };
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "dirhistory"
        "history"
      ];
    };

    sessionVariables = {
      CARAPACE_BRIDGES = "zsh,fish,bash,inshellisense";
    };

    shellAliases = {
      cat = "bat";
      ff = "clear";
      lg = "lazygit";
      ls = "eza --icons always --total-size -lh";
      man = "batman";
      no = "yes n";
      # running emacs in term gives term emacs
      # DMENU uses the actuall binary
      emacs = "emacsclient -a 'emacs'";
      c = "clear";
      clear = "clear && fastfetch";
      tree = "eza -T --icons always";
    };

    initContent = ''
      if command -v tmux &> /dev/null && [ -n "$PS1" ] && [[ -z "$NO_TMUX" ]] && [[ "$TERM" != linux ]] && [[ -z "$INSIDE_EMACS" ]] && [[ ! "$TERM" =~ screen ]] && [[ ! "$TERM" =~ tmux ]] && [ -z "$TMUX" ]; then
         exec tmux new-session -A -s main
      fi

      unsetopt BANG_HIST
      export PATH="$PATH:/run/current-system/bin"

      export NIX_DIR=/etc/nixos

      export PATH="$PATH:$HOME/.cargo/bin"
      zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
      setopt NO_CASE_GLOB
      zstyle ':completion:*' matcher-list 'm:{[:lower:]}={[:upper:]}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

      vterm_printf() {
          if [ -n "$TMUX" ] \
              && { [ "''${TERM%%-*}" = "tmux" ] \
                  || [ "''${TERM%%-*}" = "screen" ]; }; then
              # Tell tmux to pass the escape sequences through
              printf "\ePtmux;\e\e]%s\007\e\\" "$1"
          elif [ "''${TERM%%-*}" = "screen" ]; then
              # GNU screen (screen, screen-256color, screen-256color-bce)
              printf "\eP\e]%s\007\e\\" "$1"
          else
              printf "\e]%s\e\\" "$1"
          fi
      }

      fastfetch

      _splatoon_venv() {
        local venv="$HOME/splatoon/.venv"
        if [[ "$PWD" == "$HOME/splatoon" || "$PWD" == "$HOME/splatoon/"* ]]; then
          # inside ~/splatoon or any subdir: make sure our venv is active
          [[ "$VIRTUAL_ENV" != "$venv" ]] && source "$venv/bin/activate"
        elif [[ "$VIRTUAL_ENV" == "$venv" ]] && (( $+functions[deactivate] )); then
          # left the tree: deactivate, but only if it's this venv
          deactivate
        fi
      }

      autoload -U add-zsh-hook
      add-zsh-hook chpwd _splatoon_venv
      _splatoon_venv   # also run once at shell startup

      docker() {
        case "$1" in
          clean)
            command docker system prune -af
            ;;
           *)
            command docker "$@"
            ;;
        esac
      }

      gtoken() {
        cat "''${1:-$HOME/splatoon/splatnet3-token-util/config}.txt" | grep "gtoken" | cut -d'"' -f4 | xclip -sel clip               
      }

      # xclip() {
      #   if [[ -z $1 ]]; then
      #     command xclip -selection clipboard
      #   elif [[ $1 == help ]]; then
      #     echo "USAGE: xclip [SELECTION]"
      #   else
      #     command xclip -selection "$1"
      #   fi
      # }

      usage() {
        history | awk '{CMD[$2]++;count++;}END { for (a in CMD)print CMD[a] " " CMD[a]/count*100 "% " a;}' | grep -v "./" | column -c3 -s " " -t | sort -nr | nl |  head -n10
      }

      alias cursor='echo -ne "\e[6 q"'
    '';
  };

  # Makes things like cava run without tmux because
  # since no shell is started no tmux happens
  # Alslo NO_TMUX=1 can be set for st+shell but no tmux
  home.packages = [
    (pkgs.writeShellScriptBin "st-plain" ''
      NO_TMUX=1 exec st -c st-256color-plain "$@"
    '')
    # (pkgs.writeShellScriptBin "cava-st" ''
    #   exec st -c st-256color-plain -e cava "$@"
    # '')
  ];
}
