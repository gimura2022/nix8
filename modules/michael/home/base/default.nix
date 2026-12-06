{ self, ... }:
{
  flake.modules.homeManager.michael-base = {
    imports = with self.modules.homeManager; [
      base
    ];

    nix8.base.username = "michael";
  };
}
