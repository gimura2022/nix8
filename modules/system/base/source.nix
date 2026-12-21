{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.source =
    { config, ... }:
    let
      cfg = config.nix8.source;
    in
    {
      options.nix8.source.enable = mkEnableOption "source";

      config = mkIf cfg.enable {
        nix.registry.nix8.to = {
          type = "path";
          path = "/etc/nix8";
        };

        users.groups.source = { };
      };
    };
}
