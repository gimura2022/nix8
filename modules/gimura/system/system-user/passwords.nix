{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-passwords =
    { config, ... }:
    let
      cfg = config.gimura.passwords;
    in
    {
      options.gimura.passwords.enable = mkEnableOption "gimura passwords";

      config = mkIf cfg.enable {
        sops.secrets = {
          gimura-password.neededForUsers = true;
          root-password.neededForUsers = true;
        };

        users.users = {
          gimura.hashedPasswordFile = config.sops.secrets.gimura-password.path;
          root.hashedPasswordFile = config.sops.secrets.root-password.path;
        };
      };
    };
}
