{
  flake.modules.nixos.gimura-server-ftp = {
    systemd.tmpfiles.rules = [
      "d /srv/ftp/pub 0755 ftp ftp - -"
    ];

    services.vsftpd = {
      enable = true;
      anonymousUser = true;
      anonymousUserHome = "/srv/ftp";
      writeEnable = false;
      extraConfig = ''
        anon_root=/srv/ftp/pub
        pasv_enable=YES
        pasv_min_port=30000
        pasv_max_port=30100
      '';
    };

    networking.firewall = {
      enable = true;
      allowedTCPPorts = [ 21 ];
      allowedTCPPortRanges = [
        {
          from = 30000;
          to = 30100;
        }
      ];
    };
  };
}
