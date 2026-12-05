{
  flake.modules.nixos.gimura-graphical = {
    users.users.gimura.extraGroups = [
      "input"
      "audio"
      "video"
    ];
  };
}
