{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-sops =
    { config, ... }:
    let
      cfg = config.gimura.sops;
    in
    {
      options.gimura.sops = {
        enable = mkEnableOption "gimura sops";
      };

      config = mkIf cfg.enable {
        nix8.sops = {
          enable = true;

          systemSecret = "gimura-system";
        };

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
