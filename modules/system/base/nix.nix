{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.nix =
    { pkgs, config, ... }:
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

          channel.enable = false;
          nixPath = [ "nixpkgs=${pkgs.path}" ];
        };
      };
    };
}
