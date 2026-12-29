{ inputs, ... }:
{
  # Enables the `flake.modules.<class>.<name>` option used by every feature file.
  imports = [ inputs.flake-parts.flakeModules.modules ];

  systems = [ "x86_64-linux" ];
}
