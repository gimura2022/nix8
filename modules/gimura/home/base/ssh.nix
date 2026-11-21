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
    { config, lib, ... }:
    let
      cfg = config.gimura.ssh;
    in
    {
      options.gimura.ssh.enable = mkEnableOption "gimura ssh";

      config = mkIf cfg.enable {
        sops.secrets.gimura-ssh-private = { };

        home = {
          file.".ssh/id_ed25519.pub".text = sshPublicKey;

          activation.gimura-setup-ssh-private-key = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
            mkdir -p /home/gimura/.ssh
            ln -sf ${config.sops.secrets.gimura-ssh-private.path} /home/gimura/.ssh/id_ed25519
          '';
        };
      };
    };
}
