{
  flake.modules.darwin.finder = { pkgs, ... }: {
    system.defaults.finder.ShowPathbar = true;
    system.defaults.finder.ShowStatusBar = false;
    system.defaults.finder._FXShowPosixPathInTitle = false;

    system.defaults.finder.QuitMenuItem = false;
    system.defaults.finder.FXDefaultSearchScope = "SCcf";
    system.defaults.finder.FXEnableExtensionChangeWarning = false;

    system.defaults.finder.ShowHardDrivesOnDesktop = false;
    system.defaults.finder.ShowMountedServersOnDesktop = false;
    system.defaults.finder.ShowRemovableMediaOnDesktop = false;
    system.defaults.finder.ShowExternalHardDrivesOnDesktop = false;

    system.defaults.finder.FXPreferredViewStyle = "Nlsv";
  };
}
