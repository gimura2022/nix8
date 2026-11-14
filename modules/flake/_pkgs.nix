{ inputs, ... }:
{
  config = {
    perSystem = { system, ... }: {
      config = {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;

          overlays = [
            (final: _: {
              stable = import inputs.nixpkgs-stable {
                inherit (final.stdenv.hostPlatform) system;
                inherit (final) config;
              };
            })
          ];
        };
      };
    };
  };
}
