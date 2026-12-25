{
  flake.modules.darwin.ghostty = {
    homebrew.casks = [ "ghostty" ];
  };

  flake.modules.homeManager.ghostty = { pkgs, ... }: {
    programs.ghostty = {
      enable = true;
      package = null;
      settings = {
        font-size = 14;
        font-family = "Maple Mono";
        theme = "light:Gruvbox Material Light,dark:Gruvbox Material Dark";
        font-thicken = true;
        confirm-close-surface = false;
        shell-integration-features = "ssh-env,ssh-terminfo";
        quick-terminal-position = "center";
        quick-terminal-size = "66%,66%";
        quick-terminal-animation-duration = 0.3;
        keybind = [
          "super+l=text:\\x1bl"
          "super+h=text:\\x1bh"
          "super+k=text:\\x1bk"
          "super+j=text:\\x1bj"
          "super+p=text:\\x1bp"
          "super+n=text:\\x1bn"
          "super+t=text:\\x1bt"
          "super+e=text:\\x1be"
          "super+w=text:\\x1bw"
          "super+q=text:\\x1bq"
          "super+up=text:\\x1b[1;3A"
          "super+down=text:\\x1b[1;3B"
          "super+left=text:\\x1b[1;3D"
          "super+right=text:\\x1b[1;3C"
          "super+s=text:\\x1bs"
          "super+a=text:\\x1bv"
          "super+r=text:\\x00"

          "super+digit_1=text:\\x1b1"
          "super+digit_2=text:\\x1b2"
          "super+digit_3=text:\\x1b3"
          "super+digit_4=text:\\x1b4"
          "super+digit_5=text:\\x1b5"
          "super+digit_6=text:\\x1b6"
          "super+digit_7=text:\\x1b7"
          "super+digit_8=text:\\x1b8"
          "super+digit_9=text:\\x1b9"

          "super+shift+r=text:\\x1bR"
          "super+shift+s=text:\\x1bS"
          "super+shift+e=text:\\x1bE"
        ];
      };
    };

    fonts.fontconfig.enable = true;
    home.packages = with pkgs; [
      maple-mono.truetype
      maple-mono.NF-unhinted
      maple-mono.NF-CN-unhinted
    ];
  };
}
