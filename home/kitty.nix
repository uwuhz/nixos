{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 13.5;
    };
    settings = {
      background_opacity = "0.75";
      dynamic_background_opacity = true;
    };
  };
}
