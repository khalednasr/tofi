{
  flake.modules.darwin.misc = { pkgs, ... }: {
    system.defaults.dock.autohide = true;
    system.defaults.dock.show-recents = false;

    homebrew.casks = [
      "hammerspoon/tap/hammerspoon2"
      # "rectangle"
      # "multitouch"
      "unsloth"
      "tailscale-app"
      "kicad"
      "steam"
      "signal"
      "whatsapp"
      "microsoft-teams"
      "microsoft-word"
      "microsoft-excel"
      "microsoft-powerpoint"
    ];

    environment.systemPackages = with pkgs; [
      caligula
    ];
  };
}
