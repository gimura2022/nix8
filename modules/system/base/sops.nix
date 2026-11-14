{
  self,
  inputs,
  lib,
  ...
}:
let
  inherit (lib)
    mkOption
    mkEnableOption
    mkIf
    types
    ;
  inherit (self.lib.constants)
    rootDir
    ;
in
{
  flake.modules.nixos.sops =
    { config, ... }:
    let
      inherit (cfg)
        systemSecret
        ;

      cfg = config.nix8.sops;

      keyFile = "/var/lib/nix8/keys/${systemSecret}";
    in
    {
      imports = [
        inputs.sops-nix.nixosModules.sops
      ];

      options.nix8.sops = {
        enable = mkEnableOption "sops";

        systemSecret = mkOption {
          type = types.str;

          description = ''
            Name for a file in /var/lib/nix8/keys and in secrets/
            that contains encrypted secrets and key for decryption.
          '';

          default = throw ''
            System secret file name is not set.

            Please set `nix8.sops.systemSecret' to build system configuration.
          '';
        };
      };

      config = mkIf cfg.enable {
        sops = {
          defaultSopsFile = "${rootDir}/secrets/${systemSecret}.yaml";
          age.keyFile = keyFile;
        };

        systemd.services.nix8-check-system-secret = {
          description = "Check is nix8 system secret available";

          wantedBy = [ "multi-user.target" ];

          serviceConfig = {
            Type = "oneshot";
            RemainAfterExit = true;
          };

          unitConfig.OnFailure = "emergency.target";

          script = ''
            if [ ! -f ${keyFile} ]; then
              exit 1
            fi
          '';
        };
      };
    };
}
