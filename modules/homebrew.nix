{ inputs, ... }: {
  flake-file.inputs.nix-homebrew.url = "github:zhaofengli/nix-homebrew";

  flake.modules.darwin.homebrew = { config, ... }: {
    imports = [
      inputs.nix-homebrew.darwinModules.nix-homebrew
    ];

    homebrew.enable = true;
    homebrew.user = config.system.primaryUser;
    homebrew.onActivation.cleanup = "zap";

    homebrew.brews = [
      "json-c"
      "libunistring"
      "gettext"
      "pcre2"
      "git"
    ];

    nix-homebrew = {
      enable = true;
      enableRosetta = false;
      user = config.system.primaryUser;
    };
  };
}
