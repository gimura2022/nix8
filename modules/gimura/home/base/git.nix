{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
  inherit (self.lib.gimura.constants)
    email
    ;
in
{
  flake.modules.homeManager.gimura-git =
    { config, ... }:
    let
      cfg = config.gimura.git;
    in
    {
      options.gimura.git.enable = mkEnableOption "gimura git";

      config = mkIf cfg.enable {
        programs.git = {
          enable = true;

          settings = {
            user = {
              inherit email;

              name = "gimura";
            };
          };
        };
      };
    };
}
