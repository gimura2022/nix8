{ self, lib, ... }:
let
  inherit (lib)
    mkForce
    ;
  inherit (self.lib.constants)
    stateVersion
    ;
in
{
  flake.modules.nixos.container-guest = {
    networking.useHostResolvConf = mkForce false;

    services.resolved.enable = true;

    system = { inherit stateVersion; };
  };
}
