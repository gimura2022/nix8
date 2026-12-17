{
  self,
  inputs,
  lib,
  ...
}:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.disk = {
    imports = with self.modules.nixos; [
      inputs.disko.nixosModules.disko

      preservation
      tmp
    ];

    nix8 = {
      preservation.enable = mkDefault true;
      tmp.enable = mkDefault true;
    };
  };
}
