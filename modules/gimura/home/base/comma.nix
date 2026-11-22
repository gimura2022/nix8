{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.homeManager.gimura-comma =
    { config, ... }:
    let
      cfg = config.gimura.comma;
    in
    {
      imports = [
        inputs.nix-index-database.homeModules.default
      ];

      options.gimura.comma.enable = mkEnableOption "gimura comma";

      config = mkIf cfg.enable {
        programs.nix-index-database.comma.enable = true;
      };
    };
}
