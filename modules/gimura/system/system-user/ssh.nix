{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.gimura-ssh =
    { config, ... }:
    let
      cfg = config.gimura.ssh;
    in
    {
      options.gimura.ssh.enable = mkEnableOption "gimura ssh";

      config = mkIf cfg.enable {
        users.users.gimura.openssh.authorizedKeys.keyFiles = [
          config.sops.secrets.gimura-ssh-public.path
        ];
      };
    };
}
