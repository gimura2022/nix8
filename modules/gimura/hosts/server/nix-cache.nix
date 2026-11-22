{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.lib.gimura.server.nix-cache-pub-key = mkOption {
    type = types.raw;

    description = ''
      Gimura's server nix cache public key.
    '';
  };

  config = {
    lib.gimura.server.nix-cache-pub-key = "192.168.0.104:bq+azm9mrt/nNRWhWCrafkuODyQzfWip8b9HLAb9bCo=";

    flake.modules.nixos.gimura-server-nix-cache =
      { config, ... }:
      {
        imports = with self.modules.nixos; [
          nix-cache
        ];

        sops.secrets.gimura-server-nix-cache-key = { };

        nix8.nix-cache.secretKeyFile = config.sops.secrets.gimura-server-nix-cache-key.path;
      };
  };
}
