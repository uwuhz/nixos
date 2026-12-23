{ config, pkgs, ... }:

{
  xdg.configFile."fastfetch/logo.png".source = ../configs/fastfetch/logo/nixos-girl.png;

  programs.fastfetch = {
    enable = true;
    settings = builtins.fromJSON (builtins.readFile ../configs/fastfetch/config.jsonc);
  };
}
