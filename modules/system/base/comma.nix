{ inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.comma =
    { config, ... }:
    let
      cfg = config.nix8.comma;
    in
    {
      imports = [
        inputs.nix-index-database.nixosModules.default
      ];

      options.nix8.comma.enable = mkEnableOption "comma";

      config = mkIf cfg.enable {
        programs.nix-index-database.comma.enable = true;
      };
    };
}
