{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  flake.modules.nixos.git =
    { config, ... }:
    let
      cfg = config.nix8.git;
    in
    {
      options.nix8.git.authorizedKeys = mkOption {
        type = types.listOf types.str;

        description = ''
          Authorized ssh keys that can access to git repositories.
        '';

        default = [ ];
      };

      config.users = {
        users.git = {
          isSystemUser = true;

          home = "/srv/git";
          group = "git";

          openssh.authorizedKeys.keys = cfg.authorizedKeys;
        };

        groups.git = { };
      };
    };
}
