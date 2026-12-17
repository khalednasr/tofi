{
  flake.modules.darwin.tailscale = { pkgs, ... }: {
    homebrew.casks = [ "tailscale-app" ];
  };
}
