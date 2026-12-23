{ config, pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
  };

  programs.clash-verge = {
    enable = true;
    serviceMode = true;
    autoStart = false;
  };
}
