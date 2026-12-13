{ self, ... }:
let
  inherit (self.lib.constants)
    stateVersion
    ;
in
{
  flake.modules.nixos.container-guest = {
    boot = {
      isContainer = true;
      isNspawnContainer = true;
    };

    system = { inherit stateVersion; };
  };
}
