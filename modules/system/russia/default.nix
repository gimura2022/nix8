{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkDefault
    mkIf
    ;
in
{
  flake.modules.nixos.russia =
    { config, ... }:
    let
      cfg = config.nix8.russia;
    in
    {
      imports = with self.modules.nixos; [
        zapret
      ];

      options.nix8.russia.enable = mkEnableOption "russia";

      config = mkIf cfg.enable {
        nix8.zapret.enable = mkDefault true;
      };
    };
}
