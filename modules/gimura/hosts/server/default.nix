{ self, inputs, lib, ... }:
let
  inherit (lib)
    mkForce
    ;
  inherit (inputs.nixpkgs.lib)
    nixosSystem
    ;
in
{
  flake.nixosConfigurations.gimura-server = nixosSystem {
    modules = with self.modules.nixos; [
      base
      russia
      server

      gimura-base
      gimura-system-user

      gimura-server-disk
      gimura-server-git

      {
        nix8.base.hostName = "nixos-server";

        nix.gc.automatic = mkForce false;

        networking.firewall.allowedTCPPorts = [ 8000 ];
      }

      ./_hardware.nix
    ];
  };
}
