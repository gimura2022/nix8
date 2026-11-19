{ inputs, lib, ... }:
let
  inherit (lib)
    mkOption
    mkEnableOption
    mkIf
    types
    ;
in
{
  flake.modules.nixos.zapret =
    { config, ... }:
    let
      cfg = config.nix8.zapret;
    in
    {
      imports = [
        inputs.zapret-discord-youtube.nixosModules.withTestTools
      ];

      options.nix8.zapret = {
        enable = mkEnableOption "zapret";

        config = mkOption {
          type = types.str;

          description = ''
            Name of config of zapret-discord-youtube.
          '';

          default = "general (EXP)";
        };
      };

      config = mkIf cfg.enable {
        services.zapret-discord-youtube = {
          enable = true;
          configName = cfg.config;
        };
      };
    };
}
