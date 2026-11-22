{ self, lib, ... }:
let
  inherit (lib)
    mkOption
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
      options.nix8.base.username = mkOption {
        type = types.str;

        description = ''
          Home manager username.
        '';

        default = throw ''
          You must set username for home manager module.
        '';
      };

      config.home = {
        inherit stateVersion;
        inherit (cfg) username;

        homeDirectory = "/home/${cfg.username}";
      };
    };
}
