{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-sops =
    { config, ... }:
    let
      cfg = config.michael.sops;
    in
    {
      options.michael.sops = {
        enable = mkEnableOption "michael sops";
      };

      config = mkIf cfg.enable {
        nix8.sops = {
          enable = true;

          systemSecret = "michael-system";
        };
      };
    };
}
