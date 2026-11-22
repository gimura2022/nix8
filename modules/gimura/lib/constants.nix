{ lib, ... }:
let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options.flake.lib.gimura.constants = mkOption {
    type = types.raw;

    description = ''
      Gimura user constants.
    '';
  };

  config.flake.lib.gimura.constants = {
    email = "gimura0001@gmail.com";

    sshPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN4lnWEvEWGloZ0tJdQGyMH5EHcvNaMHvvFlXS2f6rAV gimura";
    nixPublicKey = "gimura:XT1+DnU6c+xovOvWuH+zavVoqlvdPS02Jm8t3pF5vJA=";
  };
}
