{ self, inputs, ... }:
let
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
      gimura-server-nix-cache

      {
        nix8.base.hostName = "nixos-server";

        networking.firewall.allowedTCPPorts = [ 8000 ];
      }

      ./_hardware.nix
    ];
  };
}
