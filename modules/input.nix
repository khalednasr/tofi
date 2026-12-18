{
  flake.modules.darwin.input = { pkgs, ... }: {
    system.defaults.trackpad.TrackpadThreeFingerVertSwipeGesture = 0;
    system.defaults.trackpad.TrackpadThreeFingerHorizSwipeGesture = 0;

    system.defaults.NSGlobalDomain.KeyRepeat = 2;
    system.defaults.NSGlobalDomain.InitialKeyRepeat = 15;
    system.defaults.NSGlobalDomain."com.apple.trackpad.scaling" = 1.75;

    system.keyboard.enableKeyMapping = true;
    system.keyboard.swapLeftCtrlAndFn = true;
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

    services.skhd.enable = true;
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
    
    # ^ -> ~
    # Shift + ^ -> ^
    services.skhd.skhdConfig = ''
      0x21 : skhd -t "/"
      shift - 0x21 : skhd -t "\\"

      0x29 : skhd -t "["
      0x27 : skhd -t "]"

      shift - 0x29 : skhd -t "{"
      shift - 0x27 : skhd -t "}"

      0x1B : skhd -t "|"
      0x18 : skhd -t "`"

      0x0A : skhd -t "~"
      shift - 0x0A : skhd -t "^"

      ctrl + alt - t : open -n -a "Ghostty"
      ctrl + alt + cmd - t : NO_TMUX=1 ghostty
      ctrl + alt - e : ghostty -e yazi /Users/nasrk

      ctrl + alt - b : open -n -a "Vivaldi"
      ctrl + alt - f : open -a "Finder"
    '';
  };
}
