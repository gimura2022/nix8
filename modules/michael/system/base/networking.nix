{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-networking =
    { config, ... }:
    let
      cfg = config.michael.networking;
    in
    {
      options.michael.networking.enable = mkEnableOption "michael networking";

      config = mkIf cfg.enable {
        users.users.michael.extraGroups = [
          "networkmanager"
        ];
      };
    };
}
