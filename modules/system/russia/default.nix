{ self, lib, ... }:
let
  inherit (lib)
    mkDefault
    ;
in
{
  flake.modules.nixos.russia = {
    imports = with self.modules.nixos; [
      zapret
    ];

    nix8.zapret.enable = mkDefault true;
  };
}
