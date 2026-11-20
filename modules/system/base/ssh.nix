{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.ssh =
    { config, ... }:
    let
      cfg = config.nix8.ssh;
    in
    {
      options.nix8.ssh.enable = mkEnableOption "ssh";

      config = mkIf cfg.enable {
        services.openssh = {
          enable = true;
          openFirewall = true;

          settings = {
            PasswordAuthentication = false;
            PermitRootLogin = "no";
          };
        };
      };
    };
}
