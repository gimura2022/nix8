{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.nix =
    { config, ... }:
    let
      cfg = config.nix8.nix;
    in
    {
      options.nix8.nix.enable = mkEnableOption "nix";

      config = mkIf cfg.enable {
        nix = {
          settings = {
            auto-optimise-store = true;

            experimental-features = [
              "nix-command"
              "flakes"
            ];
          };

          gc = {
            automatic = true;
            dates = "weekly";
            options = "--delete-older-than 5d";
          };

          registry.nix8.to = {
            type = "path";
            path = "/etc/nix8";
          };
        };
      };
    };
}
