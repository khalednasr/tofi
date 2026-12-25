{
  perSystem =
    { pkgs, ... }:
    with pkgs;
    {
      devShells.default = pkgs.mkShell {
        packages = [ nodejs ];
        shellHook = ''
          ln -sf "/Applications/Hammerspoon 2.app/Contents/Resources/hammerspoon.d.ts" ./modules/hammerspoon/src/hammerspoon.d.ts
        '';
      };
    };
}
