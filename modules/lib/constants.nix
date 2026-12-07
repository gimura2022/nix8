{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.constants = mkOption {
    type = types.raw;

    description = ''
      Global nix8 constants used in other config modules.
    '';
  };

  config.flake.lib.constants = {
    rootDir = ./../..;

    stateVersion = "27.05";
  };
}
