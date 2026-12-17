{ lib, ... }:
let
  inherit (lib)
    mkOption
    mkForce
    types
    ;
in
{
  flake.modules.nixos.server-nix-cache =
    { pkgs, config, ... }:
    let
      cfg = config.nix8.server.nix-cache;
    in
    {
      options.nix8.server.nix-cache = {
        secretKeyFile = mkOption {
          type = types.str;

          description = ''
            Secret key file for nix cache server.
          '';
        };

        trustedKeys = mkOption {
          type = types.listOf types.str;

          description = ''
            Trusted nix public keys for cache that allows copy derivations via ssh.
          '';

          default = [ ];
        };

        trustedUsers = mkOption {
          type = types.listOf types.str;

          description = ''
            Trusted users for nix cache that can copy derivations to cache via ssh.
          '';

          default = [ ];
        };
      };

      config = {
        nix = {
          gc.automatic = mkForce false;

          settings = {
            extra-trusted-public-keys = cfg.trustedKeys;
            trusted-users = cfg.trustedUsers;
          };
        };

        services.nix-serve = {
          inherit (cfg) secretKeyFile;

          enable = true;
          package = pkgs.nix-serve-ng;
        };
      };
    };
}
