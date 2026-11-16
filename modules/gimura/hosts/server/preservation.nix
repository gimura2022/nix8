{
  flake.modules.nixos.gimura-server-preservation.preservation = {
    enable = true;

    preserveAt."/persistent" = {
      directories = [
        "/etc/nix8"
        "/var/lib/nix8"

        {
          directory = "/var/lib/nixos";
          inInitrd = true;
        }
      ];

      files = [
        {
          file = "/etc/machine-id";
          inInitrd = true;
        }
      ];
    };
  };
}
