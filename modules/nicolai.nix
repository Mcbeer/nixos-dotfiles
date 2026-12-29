{ config, ... }:
let
  inherit (config.flake.modules) homeManager;
in
{
  flake.modules.nixos.nicolai = {
    # No password or full name here: the installer account keeps both.
    # users.mutableUsers stays at its default (true), so `passwd` changes persist.
    users.users.nicolai = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
        "gamemode"
      ];
    };

    home-manager.users.nicolai.imports = [ homeManager.niri ];
  };
}
