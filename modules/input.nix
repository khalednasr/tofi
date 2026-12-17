{
  flake.modules.darwin.input = { pkgs, ... }: {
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
    # ^ -> ^
    services.skhd.skhdConfig = ''
      0x21 : skhd -t "/"
      shift - 0x21 : skhd -t "\\"

      0x29 : skhd -t "["
      0x27 : skhd -t "]"

      shift - 0x29 : skhd -t "{"
      shift - 0x27 : skhd -t "}"

      0x1B : skhd -t "|"
      0x18 : skhd -t "`"

      0x0A : skhd -t "^"
    '';
  };
}
