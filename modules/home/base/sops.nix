{
  self,
  inputs,
  lib,
  ...
}:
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
  flake.modules.homeManager.sops =
    { config, ... }:
    let
      inherit (config.home)
        username
        ;

      cfg = config.nix8.sops;
    in
    {
      imports = [
        inputs.sops-nix.homeManagerModules.sops
      ];

      options.nix8.sops.enable = mkEnableOption "sops";

      config = mkIf cfg.enable {
        sops = {
          defaultSopsFile = "${rootDir}/secrets/${username}-user.yaml";
          age.keyFile = "/var/lib/nix8/keys/${username}-user";
        };
      };
    };
}
