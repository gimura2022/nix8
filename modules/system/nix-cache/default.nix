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
    { pkgs, config, ... }:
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

        services.nix-serve = {
          inherit (cfg) secretKeyFile;

          enable = true;
          package = pkgs.nix-serve-ng;
        };
      };
    };
}
