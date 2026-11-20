{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
  inherit (self.lib.gimura.constants)
    sshPublicKey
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
        users.users.gimura.openssh.authorizedKeys.keys = [ sshPublicKey ];
      };
    };
}
