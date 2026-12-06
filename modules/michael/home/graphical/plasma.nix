{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.michael-plasma =
    { config, ... }:
    let
      cfg = config.michael.plasma;
    in
    {
      imports = [
        inputs.plasma-manager.homeModules.plasma-manager
      ];

      options.michael.plasma.enable = mkEnableOption "michael plasma";

      config = mkIf cfg.enable {
        programs.plasma.enable = true;
      };
    };
}
