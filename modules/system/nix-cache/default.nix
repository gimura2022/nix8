{ lib, ... }:
let
  inherit (lib)
    mkOption
    mkForce
    types
    ;
in
{
  flake.modules.nixos.nix-cache =
    { config, ... }:
    let
      cfg = config.nix8.nix-cache;
    in
    {
      options.nix8.nix-cache.secretKeyFile = mkOption {
        type = types.str;

        description = ''
          Secret key file for nix cache server.
        '';
      };

      config = {
        nix.gc.automatic = mkForce false;

        networking.firewall.allowedTCPPorts = [ 5000 ];

        services.nix-serve = {
          inherit (cfg) secretKeyFile;

          enable = true;
        };
      };
    };
}
