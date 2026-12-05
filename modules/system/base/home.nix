{ inputs, lib, ... }:
let
  inherit (lib)
    mkOption
    mkEnableOption
    mkIf
    types
    ;
in
{
  imports = [
    inputs.home-manager.flakeModules.home-manager
  ];

  flake.modules.nixos.home =
    { config, ... }:
    let
      cfg = config.nix8.home;
    in
    {
      imports = [
        inputs.home-manager.nixosModules.default
      ];

      options.nix8.home = {
        enable = mkEnableOption "home manager";

        users = mkOption {
          type = types.attrsOf types.deferredModule;

          description = ''
            Home manager options for specific user.
          '';

          default = { };
        };
      };

      config.home-manager.users = mkIf cfg.enable cfg.users;
    };
}
