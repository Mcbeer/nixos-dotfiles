{ inputs, ... }:
{
  flake.modules.nixos.home-manager =
    { config, ... }:
    {
      imports = [ inputs.home-manager.nixosModules.home-manager ];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        # Follow the install-time value from /etc/nixos/configuration.nix.
        sharedModules = [ { home.stateVersion = config.system.stateVersion; } ];
      };
    };
}
