{
  perSystem = { pkgs, ... }: {
    devShells = rec {
      nix8 = pkgs.mkShell {
        packages = with pkgs; [ sops ];
      };

      default = nix8;
    };
  };
}
