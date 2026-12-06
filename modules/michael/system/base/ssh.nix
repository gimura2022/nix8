{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.michael-ssh =
    { config, ... }:
    let
      cfg = config.michael.ssh;
    in
    {
      options.michael.ssh.enable = mkEnableOption "michael ssh";

      config = mkIf cfg.enable {
        users.users.michael.openssh.authorizedKeys.keys = with self.lib; [
          michael.constants.sshPublicKey
          gimura.constants.sshPublicKey
        ];
      };
    };
}
