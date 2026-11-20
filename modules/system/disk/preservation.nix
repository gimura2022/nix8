{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.preservation =
    { config, ... }:
    let
      cfg = config.nix8.preservation;
    in
    {
      imports = [
        inputs.preservation.nixosModules.default
      ];

      options.nix8.preservation.enable = mkEnableOption "preservation";

      config = mkIf cfg.enable {
        preservation = {
          enable = true;

          preserveAt."/persistent" = {
            directories = [
              "/etc/nix8"
              "/var/lib/nix8"

              "/var/lib/systemd/timers"
              "/var/log"

              {
                directory = "/var/lib/nixos";
                inInitrd = true;
              }
            ];

            files = [
              {
                file = "/etc/machine-id";
                inInitrd = true;
              }
            ];
          };
        };

        systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ];
      };
    };
}
