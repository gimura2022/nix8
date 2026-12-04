{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.packages =
    { pkgs, config, ... }:
    let
      cfg = config.nix8.packages;
    in
    {
      options.nix8.packages.enable = mkEnableOption "packages";

      config = mkIf cfg.enable {
        environment.systemPackages = with pkgs; [
          unzip
          zip
          wget
          file
          eject
        ];
      };
    };
}
