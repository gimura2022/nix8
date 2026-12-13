{
  flake.modules.nixos.gimura-server-wg = { config, ... }: {
    sops.secrets.gimura-server-wg-private-key = { };

    networking = {
      firewall = {
        allowedUDPPorts = [ 51820 ];
        checkReversePath = "loose";

        interfaces.wg0 = {
          inherit (config.networking.firewall) allowedTCPPorts allowedUDPPorts;
        };
      };

      wg-quick.interfaces.wg0 = {
        address = [ "10.10.0.3/24" ];
        privateKeyFile = config.sops.secrets.gimura-server-wg-private-key.path;

        peers = [
          {
            allowedIPs = [ "10.10.0.1/32" ];
            endpoint = "62.109.21.174:51820";

            publicKey = "T+6hi0y6+OWWtE9mKmqKJ+7OrY/9Yg2viNlsVo94EU0=";
            persistentKeepalive = 25;
          }
        ];
      };
    };
  };
}
