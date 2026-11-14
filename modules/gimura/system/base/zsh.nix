{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-zsh =
    { pkgs, config, ... }:
    let
      cfg = config.gimura.zsh;
    in
    {
      options.gimura.zsh.enable = mkEnableOption "gimura zsh";

      config = mkIf cfg.enable {
        programs.zsh.enable = true;
        users.users.gimura.shell = pkgs.zsh;
      };
    };
}
