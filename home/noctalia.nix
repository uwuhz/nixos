{ config, pkgs, ... }:

{
  programs.noctalia = {
    enable = true;
    settings = ../configs/noctalia/config.toml;
    systemd.enable = true;
  };
}
