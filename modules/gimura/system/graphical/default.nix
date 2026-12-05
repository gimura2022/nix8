{ self, ... }:
{
  flake.modules.nixos.gimura-graphical = {
    users.users.gimura.extraGroups = [
      "input"
      "audio"
      "video"
    ];

    nix8.home.users.gimura.imports = with self.modules.homeManager; [
      gimura-graphical
    ];
  };
}
