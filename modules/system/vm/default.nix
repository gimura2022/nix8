{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.vm = { config, ... }:
    let
      cfg = config.nix8.vm;
    in
    {
      options.nix8.vm.enable = mkEnableOption "vm";

      config = mkIf cfg.enable {
        nix8.boot.uefi = true;

        fileSystems."/" = {
          device = "/dev/vda1";
          fsType = "ext4";
        };
      };
    };
}
