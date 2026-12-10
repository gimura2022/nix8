{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    mkDefault
    types
    ;
  inherit (self.lib.constants)
    stateVersion
    ;
in
{
  flake.modules.homeManager.base =
    { config, ... }:
    let
      cfg = config.nix8.base;
    in
    {
      imports = with self.modules.homeManager; [
        sops
        ssh
      ];

      options.nix8.base.username = mkOption {
        type = types.str;

        description = ''
          Home manager username.
        '';

        default = throw ''
          You must set username for home manager module.
        '';
      };

      config = {
        nix8 = {
          sops.enable = mkDefault true;
          ssh.enable = mkDefault false;
        };

        home = {
          inherit stateVersion;
          inherit (cfg) username;

          enableNixpkgsReleaseCheck = false;

          homeDirectory = "/home/${cfg.username}";
        };
      };
    };
}
