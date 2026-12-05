{ lib, ... }:
let
  inherit (lib)
    mkEnableOption
    mkIf
    ;
in
{
  flake.modules.nixos.audio =
    { config, ... }:
    let
      cfg = config.nix8.audio;
    in
    {
      options.nix8.audio.enable = mkEnableOption "audio";

      config = mkIf cfg.enable {
        security.rtkit.enable = true;

        services.pipewire = {
          enable = true;

          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
        };
      };
    };
}
