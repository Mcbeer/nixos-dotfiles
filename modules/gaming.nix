{
  flake.modules.nixos.gaming =
    { lib, pkgs, ... }:
    {
      nixpkgs.config.allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "steam"
          "steam-unwrapped"
        ];

      programs.steam.enable = true;
      programs.gamemode.enable = true;

      environment.systemPackages = [
        pkgs.bottles
        pkgs.mangohud
      ];
    };
}
