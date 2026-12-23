{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    btop
    yazi
    mousepad
    qq
    wechat
    vlc
    splayer-next
    telegram-desktop
    qbittorrent
    onlyoffice-desktopeditors
  ];
}
