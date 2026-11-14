{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-networking =
    { config, ... }:
    let
      cfg = config.gimura.networking;
    in
    {
      options.gimura.networking.enable = mkEnableOption "gimura networking";

      config = mkIf cfg.enable {
        users.users.gimura.extraGroups = [
          "networkmanager"
        ];
      };
    };
}
