{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.preservation = { config, ... }:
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
                how = "symlink";
                configureParent = true;
              }
            ];
          };
        };

        boot.initrd.systemd.tmpfiles.settings.preservation."/sysroot/state/etc/machine-id".f = {
          argument = "uninitialized";
        };

        systemd.services.systemd-machine-id-commit = {
          unitConfig.ConditionPathIsMountPoint = [
            ""
            "/persistent/etc/machine-id"
          ];
          serviceConfig.ExecStart = [
            ""
            "systemd-machine-id-setup --commit --root /persistent"
          ];
        };
      };
    };
}
