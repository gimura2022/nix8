{ lib, ... }:
let
  inherit (lib)
    mkOption
    mkEnableOption
    mkIf
    types
    ;
in
{
  flake.modules.nixos.source =
    { config, ... }:
    let
      cfg = config.nix8.source;
    in
    {
      options.nix8.source = {
        enable = mkEnableOption "source";

        editors = mkOption {
          type = types.listOf types.str;

          description = ''
            Users that can edit configuration.
          '';

          default = [ ];
        };
      };

      config = mkIf cfg.enable {
        nix.registry.nix8.to = {
          type = "path";
          path = "/etc/nix8";
        };

        users.groups.source.members = cfg.editors;
      };
    };
}
