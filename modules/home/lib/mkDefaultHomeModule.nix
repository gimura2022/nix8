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
  options.flake.lib.mkDefaultHomeModule = mkOption {
    type = types.raw;

    description = ''
      Make default home module with basic home manager settings.
    '';
  };

  config.flake.lib.mkDefaultHomeModule = username: {
    home = {
      inherit stateVersion username;

      homeDirectory = "/home/${username}";
    };
  };
}
