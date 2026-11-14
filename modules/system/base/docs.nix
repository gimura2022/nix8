{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.docs =
    { pkgs, config, ... }:
    let
      cfg = config.nix8.docs;
    in
    {
      options.nix8.docs.enable = mkEnableOption "docs";

      config = mkIf cfg.enable {
        documentation = {
          man.enable = true;
          doc.enable = true;
          dev.enable = true;
          info.enable = true;
          nixos.enable = true;
        };

        environment.systemPackages = with pkgs; [
          man-pages
          man-pages-posix
        ];
      };
    };
}
