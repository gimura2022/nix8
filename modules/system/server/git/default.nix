{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  flake.modules.nixos.server-git =
    { pkgs, config, ... }:
    let
      cfg = config.nix8.server.git;
    in
    {
      options.nix8.server.git.authorizedKeys = mkOption {
        type = types.listOf types.str;

        description = ''
          Authorized ssh keys that can access to git repositories.
        '';

        default = [ ];
      };

      config.users = {
        users.git = {
          isSystemUser = true;

          description = "git user";

          home = "/srv/git";
          group = "git";
          shell = "${pkgs.git}/bin/git-shell";

          openssh.authorizedKeys.keys = cfg.authorizedKeys;
        };

        groups.git = { };
      };
    };
}
