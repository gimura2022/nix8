{ self, ... }:
let
  inherit (self.lib.gimura.constants)
    sshPublicKey
    ;
in
{
  flake.modules.nixos.gimura-server-git = {
    imports = with self.modules.nixos; [
      git
    ];

    nix8.git.authorizedKeys = [ sshPublicKey ];
  };
}
