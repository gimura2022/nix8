{ self, lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
  inherit (self.lib.michael.constants)
    sshPublicKey
    ;
in
{
  flake.modules.homeManager.michael-ssh =
    { config, ... }:
    let
      cfg = config.michael.ssh;
    in
    {
      options.michael.ssh.enable = mkEnableOption "michael ssh";

      config = mkIf cfg.enable {
        sops.secrets.michael-ssh-private = { };

        nix8.ssh = {
          enable = true;

          publicKey = sshPublicKey;
          privateKeyFile = config.sops.secrets.michael-ssh-private.path;
        };
      };
    };
}
