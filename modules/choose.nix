{
  flake.modules.darwin.choose = { pkgs, ... }: {
    homebrew.brews = [ "choose-gui" ];

    services.skhd.skhdConfig =
      let
        terminal = "ghostty";
        choose-bin = "/opt/homebrew/bin/choose";

        choose-ssh = pkgs.writeTextFile {
          name = "choose-ssh.sh";
          text = ''
            TERMINAL=${terminal}
            HOST=$(grep "^Host\s\+[^*]" $HOME/.ssh/config | cut -d " " -f 2- | ${choose-bin})
            [ -n "$HOST" ] && $TERMINAL -e fish -c "TERM=xterm-256color ssh $HOST; exec fish"
          '';
        };

        choose-tmuxp = pkgs.writeTextFile {
          name = "choose-tmuxp.sh";
          text = ''
            TERMINAL=${terminal}
            export TMUXP_CONFIGDIR="$HOME/.config/tmuxp"
            SESSION_NAME=$(ls $TMUXP_CONFIGDIR | sed -e 's/\.yaml$//' | ${choose-bin});
            echo $SESSION_NAME
            [ -n "$SESSION_NAME" ] && $TERMINAL -e tmuxp load --yes $SESSION_NAME
          '';
        };
      in
      ''
        ctrl + alt - s : sh ${choose-ssh}
        ctrl + alt - d : sh ${choose-tmuxp}
      '';
  };
}
