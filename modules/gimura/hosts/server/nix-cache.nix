{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
  inherit (self.lib.gimura.constants)
    nixPublicKey
    ;
in
{
  options.flake.lib.gimura.server.nixPublicKey = mkOption {
    type = types.raw;

    description = ''
      Gimura's server nix cache public key.
    '';
  };

  config.flake = {
    lib.gimura.server = { inherit nixPublicKey; };

    modules.nixos.gimura-server-nix-cache =
      { config, ... }:
      {
        imports = with self.modules.nixos; [
          server-nix-cache
        ];

        nix8.server.nix-cache = {
          secretKeyFile = config.sops.secrets.gimura-nix-priv-key.path;

          trustedKeys = [ nixPublicKey ];
          trustedUsers = [ "gimura" ];
        };
      };
  };
}
