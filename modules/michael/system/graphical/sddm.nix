{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-sddm =
    { config, ... }:
    let
      cfg = config.michael.sddm;
    in
    {
      options.michael.sddm.enable = mkEnableOption "michael sddm";

      config = mkIf cfg.enable {
        services.displayManager = {
          sddm = {
            enable = true;

            wayland = {
              enable = true;

              compositor = "kwin";
            };
          };

          autoLogin = {
            enable = true;    

            user = "michael";
          };
        };
      };
    };
}
