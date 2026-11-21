{ self, inputs, lib, ... }:
let
  inherit (lib)
    mkForce
    ;
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
  inherit (self.lib.gimura.constants)
    sshPublicKey
    ;
in
{
  flake.nixosConfigurations.gimura-server = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      disk
      git

      gimura-base
      gimura-system-user

      gimura-server-disko

      {
        nix8 = {
          base.hostName = "nixos-server";

          git.authorizedKeys = [ sshPublicKey ];

          ssh.enable = true;
          preservation.enable = false;
        };

        nix.gc.automatic = mkForce false;

        networking.firewall.allowedTCPPorts = [ 8000 ];
      }

      ./_hardware.nix
    ];
  };
}
