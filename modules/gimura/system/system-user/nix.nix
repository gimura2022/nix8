{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    mkMerge
    ;
  inherit (self.lib.gimura.constants)
    nixPublicKey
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

      config = mkMerge [
        (mkIf cfg.enable {
          nix.settings = {
            extra-trusted-public-keys = [ nixPublicKey ];

            trusted-users = [ "gimura" ];
          };
        })
        (mkIf config.gimura.sops.enable {
          sops.secrets.gimura-nix-priv-key = { };

          nix.settings.secret-key-files = [
            config.sops.secrets.gimura-nix-priv-key.path
          ];
        })
      ];
    };
}
