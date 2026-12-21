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
  flake.modules.nixos.gimura-base =
    { config, ... }:
    let
      cfg = config.gimura.base;
    in
    {
      imports = with self.modules.nixos; [
        gimura-zsh
        gimura-networking
        gimura-ssh
      ];

      options.gimura.base = {
        isWheel = mkOption {
          type = types.bool;

          description = ''
            Is gimura user in wheel group or not.
          '';
        };

        isConfigSourceEditor = mkOption {
          type = types.bool;

          description = ''
            Is gimura user in wheel group or not.
          '';
        };
      };

      config = {
        nix8 = {
          source.editors = [ "gimura" ];

          home = {
            enable = true;

            users.gimura.imports = with self.modules.homeManager; [
              gimura-base
            ];
          };
        };

        gimura = {
          zsh.enable = mkDefault true;
          networking.enable = mkDefault true;
          ssh.enable = mkDefault true;
        };

        users.users.gimura = {
          isNormalUser = true;

          extraGroups = optionals cfg.isWheel [
            "wheel"
          ];
        };
      };
    };
}
