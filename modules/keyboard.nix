{
  # Danish keyboard: niri (and its apps), tuigreet and the virtual consoles.
  # mkForce wins over layout/keymap lines that the installer wrote to /etc/nixos.
  flake.modules.nixos.keyboard =
    { lib, ... }:
    {
      # niri reads this through systemd-localed while the xkb {} block in
      # ~/.config/niri/config.kdl stays empty (the generated default).
      services.xserver.xkb = {
        layout = lib.mkForce "dk";
        variant = lib.mkForce "";
      };
      console.keyMap = lib.mkForce "dk-latin1";
    };
}
