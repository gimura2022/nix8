{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.gimura.server.constants = mkOption {
    type = types.raw;

    description = ''
      Constants related to gimura's server.
    '';
  };

  config.flake.lib.gimura.server.constants.domain = "gimura.stranik.dev";
}
