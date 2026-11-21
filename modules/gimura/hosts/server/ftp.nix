{
  flake.modules.nixos.gimura-server-ftp = {
    services.vsftpd = {
      enable = true;

      localUsers = true;
      writeEnable = true;

      chrootlocalUser = true;
      allowWriteableChroot = true;

      userlistEnable = true;
      userlist = [ "ftpuser" ];

      extraConfig = ''
        pasv_enable=YES
        pasv_min_port=51000
        pasv_max_port=51999
      '';
    };

    networking.firewall = {
      allowedTCPPorts = [ 21 ];

      allowedTCPPortRanges = [
        {
          from = 51000;
          to = 51999;
        }
      ];
    };
  };
}
