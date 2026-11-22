{ self, ... }:
{
  flake.modules.nixos.server = {
    imports = with self.modules.nixos; [
      container-host
    ];

    nix8.ssh.enable = true;
  };
}
