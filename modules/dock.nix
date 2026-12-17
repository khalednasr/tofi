{
  flake.modules.darwin.dock = { pkgs, ... }: {
    system.defaults.dock.autohide = true;
    system.defaults.dock.show-recents = false;
  };
}
