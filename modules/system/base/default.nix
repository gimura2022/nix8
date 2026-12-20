{ self, lib, ... }:
let
  inherit (lib)
    mkOption
    mkDefault
    types
    ;
  inherit (self.lib.constants)
    stateVersion
    ;
in
{
  flake.modules.nixos.base =
    { config, ... }:
    let
      cfg = config.nix8.base;
    in
    {
      imports = with self.modules.nixos; [
        boot
        docs
        networking
        nix
        stylix
        home
        sops
        ssh
        packages
        source
      ];

      options.nix8.base.hostName = mkOption {
        type = types.str;

        description = ''
          Hostname for system, you must set hostname for configuration.
        '';

        default = throw ''
          System hostname is not set.

          Please set `nix8.base.hostName' to build system configuration.
        '';
      };

      config = {
        nix8 = {
          boot.enable = mkDefault true;
          nix.enable = mkDefault true;
          stylix.enable = mkDefault true;
          docs.enable = mkDefault true;
          networking.enable = mkDefault true;
          home.enable = mkDefault false;
          sops.enable = mkDefault false;
          ssh.enable = mkDefault false;
          packages.enable = mkDefault true;
          source.enable = mkDefault true;
        };

        users.mutableUsers = false;

        networking = { inherit (cfg) hostName; };
        system = { inherit stateVersion; };
      };
    };
}
