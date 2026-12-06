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
    { config, lib, ... }:
    let
      cfg = config.michael.ssh;
    in
    {
      options.michael.ssh.enable = mkEnableOption "michael ssh";

      config = mkIf cfg.enable {
        sops.secrets.michael-ssh-private = { };

        home = {
          file.".ssh/id_ed25519.pub".text = sshPublicKey;

          activation.michael-setup-ssh-private-key = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
            mkdir -p /home/michael/.ssh
            ln -sf ${config.sops.secrets.michael-ssh-private.path} /home/michael/.ssh/id_ed25519
          '';
        };
      };
    };
}
