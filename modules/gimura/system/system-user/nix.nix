{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-nix =
    { config, ... }:
    let
      cfg = config.gimura.nix;
    in
    {
      options.gimura.nix.enable = mkEnableOption "gimura nix";

      config = mkIf (config.gimura.sops.enable && cfg.enable) {
        sops.secrets.gimura-nix-priv-key = { };

        nix.settings.secret-key-files = [
          config.sops.secrets.gimura-nix-priv-key.path
        ];
      };
    };
}
