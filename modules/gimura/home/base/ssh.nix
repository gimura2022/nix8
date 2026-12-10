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
  flake.modules.homeManager.gimura-ssh =
    { config, ... }:
    let
      cfg = config.gimura.ssh;
    in
    {
      options.gimura.ssh.enable = mkEnableOption "gimura ssh";

      config = mkIf cfg.enable {
        sops.secrets.gimura-ssh-private = { };

        nix8.ssh = {
          enable = true;

          publicKey = sshPublicKey;
          privateKeyFile = config.sops.secrets.gimura-ssh-private.path;
        };
      };
    };
}
