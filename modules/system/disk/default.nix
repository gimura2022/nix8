{ inputs, ... }:
{
  flake.modules.nixos.disk.imports = [
    inputs.disko.nixosModules.disko
    inputs.preservation.nixosModules.default
  ];
}
