{
  flake.modules.darwin.input = { pkgs, ... }: {
    system.defaults.NSGlobalDomain.KeyRepeat = 2;
    system.defaults.NSGlobalDomain.InitialKeyRepeat = 15;
    system.keyboard.enableKeyMapping = true;
    system.keyboard.swapLeftCtrlAndFn = true;

    system.defaults.CustomUserPreferences = {
      "com.apple.symbolichotkeys" = {
        AppleSymbolicHotKeys = {
          "32" = { # Mission Control ctrl+up
            enabled = false;
          };
          "33" = { # Application Windows ctrl+down
            enabled = false;
          };
        };
      };
    };
  };
}
