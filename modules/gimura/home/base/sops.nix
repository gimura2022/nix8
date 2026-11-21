{ self, inputs, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
  inherit (self.lib.constants)
    rootDir
    ;
in
{
  flake.modules.homeManager.gimura-sops =
    { config, ... }:
    let
      cfg = config.gimura.sops;
    in
    {
      imports = [
        inputs.sops-nix.homeManagerModules.sops
      ];

      options.gimura.sops.enable = mkEnableOption "gimura sops";

      config = mkIf cfg.enable {
        sops = {
          defaultSopsFile = "${rootDir}/secrets/gimura-user.yaml";
          age.keyFile = "/var/lib/nix8/keys/gimura-user";
        };
      };
    };
}
