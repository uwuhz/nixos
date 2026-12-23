{ config, pkgs, ... }:

{
  imports = [
    ./modules/boot.nix
    ./modules/network.nix
    ./modules/locale.nix
    ./modules/nvidia.nix
    ./modules/audio.nix
    ./modules/desktop.nix
    ./modules/disk.nix
    ./modules/apps.nix
  ];

  # 系统基础
  
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
  };

  zramSwap.enable = true;

  # Nix 包管理器
  
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [
      "https://mirrors.ustc.edu.cn/nix-channels/store"
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      "https://cache.nixos.org"
      "https://noctalia.cachix.org"
    ];
    trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  nixpkgs.config.allowUnfree = true;

  # 系统级字体
  
  fonts = {
    fontconfig.enable = true;
    packages = with pkgs; [
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];
  };

  # 系统状态版本
  
  system.stateVersion = "26.11";
}
