{ config, pkgs, ... }:

{
  xdg.configFile."niri/config.kdl".source = ../configs/niri/config.kdl;
}
