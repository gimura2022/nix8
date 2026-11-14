{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.gimura.constants = mkOption {
    type = types.raw;

    description = ''
      Gimura user constants.
    '';
  };

  config.flake.lib.gimura.constants = {
    email = "gimura0001@gmail.com";
  };
}
