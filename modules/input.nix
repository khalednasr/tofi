{
  flake.modules.darwin.input = { pkgs, ... }: {
    system.defaults.trackpad.TrackpadThreeFingerDrag = false;
    system.defaults.trackpad.TrackpadThreeFingerVertSwipeGesture = 0;
    system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture = 0;
    system.defaults.trackpad.TrackpadFourFingerVertSwipeGesture = 0;
    system.defaults.trackpad.TrackpadFourFingerHorizSwipeGesture = 0;
    system.defaults.trackpad.TrackpadFourFingerPinchGesture = 0;
    system.defaults.trackpad.Clicking = true;
    system.defaults.trackpad.TrackpadRightClick = true;

    system.defaults.NSGlobalDomain.KeyRepeat = 2;
    system.defaults.NSGlobalDomain.InitialKeyRepeat = 15;
    system.defaults.NSGlobalDomain."com.apple.trackpad.scaling" = 1.75;

    # system.keyboard.enableKeyMapping = true;
    # system.keyboard.swapLeftCtrlAndFn = true;
    system.defaults.CustomUserPreferences = {
      "com.apple.symbolichotkeys" = {
        AppleSymbolicHotKeys = {
          "32" = {
            # Mission Control ctrl+up
            enabled = false;
          };
          "33" = {
            # Application Windows ctrl+down
            enabled = false;
          };
        };
      };
    };

    launchd.user.agents.capslock-to-f18 = {
      serviceConfig = {
        Label = "local.capslock-to-f18";

        ProgramArguments = [
          "/usr/bin/hidutil"
          "property"
          "--set"
          ''{"UserKeyMapping":[{"HIDKeyboardModifierMappingSrc":0x700000039,"HIDKeyboardModifierMappingDst":0x70000006D}]} ''
        ];

        RunAtLoad = true;
      };
    };

    # services.skhd.enable = true;
    # Ü -> /
    # Shift+Ü -> \
    #
    # Ö -> [
    # Ä -> ]
    #
    # Shift+Ö -> {
    # Shift+Ä -> }
    #
    # ´ -> `
    # ß -> |
    #
    # ^ -> ~
    # Shift + ^ -> ^
    #
    # alt + Ö -> Ö
    # alt + Ä -> Ä
    # alt + Ü -> Ü
    # alt + ß -> ß
    # services.skhd.skhdConfig = ''
    #   0x21 : skhd -t "/"
    #   shift - 0x21 : skhd -t "\\"
    #
    #   0x29 : skhd -t "["
    #   0x27 : skhd -t "]"
    #
    #   shift - 0x29 : skhd -t "{"
    #   shift - 0x27 : skhd -t "}"
    #
    #   0x1B : skhd -t "|"
    #   0x18 : skhd -t "`"
    #
    #   0x0A : skhd -t "~"
    #   shift - 0x0A : skhd -t "^"
    #
    #   alt - 0x29 : skhd -t "ö"
    #   alt - 0x27 : skhd -t "ä"
    #   alt - 0x21 : skhd -t "ü"
    #   alt - 0x1B : skhd -t "ß"
    #   alt + shift - 0x29 : skhd -t "Ö"
    #   alt + shift - 0x27 : skhd -t "Ä"
    #   alt + shift - 0x21 : skhd -t "Ü"
    #
    #   ctrl + alt - t : open -n -a "Ghostty"
    #   ctrl + alt + cmd - t : NO_TMUX=1 ghostty
    #   ctrl + alt - e : ghostty -e yazi /Users/nasrk
    #
    #   ctrl + alt - b : open -n -a "Vivaldi"
    #   ctrl + alt - f : open -a "Finder"
    # '';
  };
}
