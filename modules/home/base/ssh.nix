{ lib, ... }:
let
  inherit (lib)
    mkOption
    mkEnableOption
    mkIf
    types
    ;
in
{
  flake.modules.homeManager.ssh =
    { config, lib, ... }:
    let
      cfg = config.nix8.ssh;
    in
    {
      options.nix8.ssh = {
        enable = mkEnableOption "ssh";

        privateKeyFile = mkOption {
          type = types.path;
          
          description = ''
            File in target system that contains private ssh key.
          '';
        };

        publicKey = mkOption {
          type = types.str;
          
          description = ''
            Ssh public key for user.
          '';
        };
      };

      config = mkIf cfg.enable {
        home = {
          file.".ssh/id_ed25519.pub".text = cfg.publicKey;

          activation.setup-ssh-private-key = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
            mkdir -p ${config.home.homeDirectory}/.ssh
            ln -sf ${cfg.privateKeyFile} ${config.home.homeDirectory}/.ssh/id_ed25519
          '';
        };
      };
    };
}
