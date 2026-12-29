# nixos

Nicolai's NixOS desktop `nicolai-nixos`: Ryzen 5 5600X, Radeon RX 7900 XTX, Niri,
Home Manager, user `nicolai`, Steam, Bottles, GameMode, MangoHud.

Machine state is not in this repo. The installer's `/etc/nixos/configuration.nix`
(boot loader, disks, `hardware-configuration.nix`, network, `system.stateVersion`) is
read at build time, so every command uses `--impure`. The installer host name is
overridden to `nicolai-nixos`. Set passwords with `passwd`, never in a file.
Never change `system.stateVersion`.

Run every command as `nicolai` on tty2 (`Ctrl+Alt+F2`): activation starts the greetd
login screen on tty1.

## First setup

The checkout is `~/nixos`. Flakes are off until the first activation:

```sh
export NIX_CONFIG="experimental-features = nix-command flakes"
```

Git is not on the system before then. For Git commands, use `nix-shell -p git`.

## Test

```sh
cd ~/nixos
nixos-rebuild build --flake .#nicolai-nixos --impure
nix store diff-closures /run/current-system ./result
nixos-rebuild test --flake .#nicolai-nixos --impure --sudo
```

`test` does not change the boot default. Press `Ctrl+Alt+F1` and log in as `nicolai`.
Check niri (`Mod+T` terminal, `Mod+D` launcher), network, `wpctl status` and
`nix shell nixpkgs#vulkan-tools -c vulkaninfo --summary`.
If it fails, reboot: the old generation is still the default.

When all is good, go back to tty2:

```sh
cd ~/nixos
nixos-rebuild boot --flake .#nicolai-nixos --impure --sudo && sudo reboot
```

If a boot fails, select the previous generation in the boot menu.

## Rebuild

After an edit in `~/nixos` (run `git add` on new files first):

```sh
cd ~/nixos
nixos-rebuild test --flake .#nicolai-nixos --impure --sudo
nixos-rebuild switch --flake .#nicolai-nixos --impure --sudo
```

## Update

```sh
cd ~/nixos
nix flake update
nixos-rebuild build --flake .#nicolai-nixos --impure
nix store diff-closures /run/current-system ./result
nixos-rebuild switch --flake .#nicolai-nixos --impure --sudo
```
