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
      server
      git

      gimura-base
      gimura-system-user

      gimura-server-disk

      {
        nix8 = {
          base.hostName = "nixos-server";

          git.authorizedKeys = [ sshPublicKey ];
        };

        nix.gc.automatic = mkForce false;

        networking.firewall.allowedTCPPorts = [ 8000 ];
      }

      ./_hardware.nix
    ];
  };
}
