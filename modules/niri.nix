{
  flake.modules.nixos.niri =
    { lib, pkgs, ... }:
    {
      # Installs niri, its session files, xdg-desktop-portal (gnome + gtk) and polkit.
      programs.niri.enable = true;

      # Niri starts xwayland-satellite on demand when it is on PATH (X11 games, Steam).
      environment.systemPackages = [ pkgs.xwayland-satellite ];

      # Text login screen that starts the niri session.
      services.greetd = {
        enable = true;
        settings.default_session.command = "${lib.getExe pkgs.tuigreet} --time --remember --cmd niri-session";
      };
    };

  # Apps that niri's generated default config binds: Mod+T terminal, Mod+D launcher.
  flake.modules.homeManager.niri =
    { pkgs, ... }:
    {
      programs.alacritty.enable = true;
      home.packages = [ pkgs.fuzzel ];
    };
}
