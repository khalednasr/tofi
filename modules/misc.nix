{
  flake.modules.darwin.misc = { pkgs, ... }: {
    system.defaults.dock.autohide = true;
    system.defaults.dock.show-recents = false;

    homebrew.casks = [
      "tailscale-app"

      "kicad"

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
