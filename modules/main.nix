{
  inputs,
  config,
  lib,
  ...
}:
let
  fish_pkg = inputs.devtools.packages.aarch64-darwin.fish;
  host = "tofi";
  user = "nasrk";
  repoDir = "/Users/${user}/Projects/tofi";
in
{
  config.flake-file.inputs.devtools.url = "github:khalednasr/devtools";

  config.flake.modules.darwin.main = {
    system.stateVersion = 7;

    nixpkgs.hostPlatform = "aarch64-darwin";

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    networking.hostName = "${host}";
    networking.localHostName = "${host}";

    system.primaryUser = "${user}";
    users.knownUsers = [ "${user}" ];

    users.users."${user}" = {
      home = "/Users/${user}";
      uid = 501;
      shell = inputs.devtools.packages.aarch64-darwin.fish;
    };

    programs.fish.enable = true;
    programs.fish.package = fish_pkg;

    environment.systemPackages = [ inputs.devtools.packages.aarch64-darwin.default ];

    imports = [ inputs.home-manager.darwinModules.home-manager ];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupCommand = "rm";
      users."${user}" = {
        imports = (lib.mapAttrsToList (name: value: value) config.flake.modules.homeManager);
        home.username = user;
        home.homeDirectory = "/Users/${user}";
        home.stateVersion = "26.11";

        programs.git.enable = true;
        programs.git.settings = {
          init.defaultBranch = "main";
          push.autoSetupRemote = true;
          user.name = "khalednasr";
          user.email = "k.nasr92@gmail.com";
        };

        programs.fish.enable = true;
        programs.fish.package = fish_pkg;
        home.file.".hushlogin".text = "";

        home.shellAliases = {
          nec = "cd ${repoDir} && nvim; cd -";
          nrb = "darwin-rebuild switch --flake ${repoDir}#${host} --sudo";
          ncg = "nix-collect-garbage --delete-old && sudo nix-collect-garbage -d";
          ssh-edit = "nvim ~/.ssh/config";
        };
      };
    };
  };

  config.flake.darwinConfigurations."${host}" = inputs.nix-darwin.lib.darwinSystem {
    system = "aarch64-darwin";
    modules = (lib.mapAttrsToList (name: value: value) config.flake.modules.darwin);
  };
}
