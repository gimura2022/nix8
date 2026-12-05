{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-greetd =
    { pkgs, config, ... }:
    let
      cfg = config.gimura.greetd;
    in
    {
      options.gimura.greetd.enable = mkEnableOption "gimura greetd";

      config = mkIf cfg.enable {
        services.greetd = {
          enable = true;

          settings = rec {
            gimura_session = {
              command = "${pkgs.greetd}/bin/agreety --cmd ${pkgs.hyprland}/bin/start-hyprland";
              user = "gimura";
            };

            default_session = gimura_session;
          };
        };
      };
    };
}
