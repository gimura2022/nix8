{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.michael.constants = mkOption {
    type = types.raw;

    description = ''
      Michael user constants.
    '';
  };

  config.flake.lib.michael.constants = {
    sshPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHmvyoAT3m6IgJ3O2XLjInXY0Z3ZbUGzc1XF8X9xWJDa michael";
  };
}
