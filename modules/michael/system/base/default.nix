{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    mkDefault
    optionals
    types
    ;
in
{
  flake.modules.nixos.michael-base =
    { config, ... }:
    let
      cfg = config.michael.base;
    in
    {
      imports = with self.modules.nixos; [
        michael-networking
        michael-ssh
        michael-locale
      ];

      options.michael.base.isWheel = mkOption {
        type = types.bool;

        description = ''
          Is michael user in wheel group or not.
        '';
      };

      config = {
        nix8.home = {
          enable = true;

          users.michael.imports = with self.modules.homeManager; [
            michael-base
          ];
        };

        michael = {
          networking.enable = mkDefault true;
          ssh.enable = mkDefault true;
          locale.enable = mkDefault true;
        };

        users.users.michael = {
          isNormalUser = true;

          extraGroups = optionals cfg.isWheel [
            "wheel"
          ];
        };
      };
    };
}
