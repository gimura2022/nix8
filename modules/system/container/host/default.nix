{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  flake.modules.nixos.container-host =
    { pkgs, config, ... }:
    let
      cfg = config.nix8.container.host;
    in
    {
      options.nix8.container.host.interface = mkOption {
        type = types.str;

        description = ''
          Name of interface that used to connect to the internet.
        '';
      };

      config = {
        environment.systemPackages = with pkgs; [ nixos-container ];

        boot.enableContainers = true;

        networking.nat = {
          enable = true;

          internalInterfaces = [ "ve-+" ];
          externalInterface = cfg.interface;
        };
      };
    };
}
