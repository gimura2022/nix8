{ self, ... }:
let
  inherit (self.lib.gimura.constants)
    sshPublicKey
    ;
in
{
  flake.modules.nixos.gimura-server-git = {
    imports = with self.modules.nixos; [
      server-git
    ];

    nix8.server.git.authorizedKeys = [ sshPublicKey ];
  };
}
