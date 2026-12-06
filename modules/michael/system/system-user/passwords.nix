{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-passwords =
    { config, ... }:
    let
      cfg = config.michael.passwords;
    in
    {
      options.michael.passwords.enable = mkEnableOption "michael passwords";

      config = mkIf cfg.enable {
        sops.secrets = {
          michael-password.neededForUsers = true;
          root-password.neededForUsers = true;
        };

        users.users = {
          michael.hashedPasswordFile = config.sops.secrets.michael-password.path;
          root.hashedPasswordFile = config.sops.secrets.root-password.path;
        };
      };
    };
}
