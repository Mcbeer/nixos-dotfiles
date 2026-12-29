{
  flake.modules.nixos.base = {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
    networking.networkmanager.enable = true;
    # The flake lives in a local Git clone (~/nixos).
    programs.git.enable = true;
  };
}
