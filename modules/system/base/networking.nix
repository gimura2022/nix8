{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.networking =
    { config, ... }:
    let
      cfg = config.nix8.networking;
    in
    {
      options.nix8.networking.enable = mkEnableOption "networking";

      config = mkIf cfg.enable {
        networking.networkmanager.enable = true;
      };
    };
}
