{ config, inputs, ... }:
let
  installerConfig = "/etc/nixos/configuration.nix";
in
{
  # Nicolai's desktop. Machine state (boot loader, disks, generated hardware config,
  # network, passwords, system.stateVersion) stays in the installer's /etc/nixos and is
  # read at evaluation time; it is never copied into this repo. Needs `--impure`.
  flake.nixosConfigurations.nicolai-nixos = inputs.nixpkgs.lib.nixosSystem {
    modules = (
      with config.flake.modules.nixos;
      [
        base
        keyboard
        amd
        audio
        niri
        gaming
        home-manager
        nicolai
      ]
    ) ++ [
      (
        { lib, ... }:
        {
          imports = [
            (
              if !(builtins ? currentSystem) then
                throw "nicolai-nixos reads ${installerConfig}; add --impure"
              else if !(builtins.pathExists installerConfig) then
                throw "nicolai-nixos: ${installerConfig} not found"
              else
                installerConfig
            )
          ];

          nixpkgs.hostPlatform = "x86_64-linux";
          # The installer default is "nixos".
          networking.hostName = lib.mkForce "nicolai-nixos";
        }
      )
    ];
  };
}
