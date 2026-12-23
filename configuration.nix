{ config, pkgs, ... }:

{
  # ==========================================
  # 1. 启动与引导
  # ==========================================

  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10;
    };

    efi.canTouchEfiVariables = true;
  };

  boot.kernelParams = [
    "quiet"
    "udev.log_level=3"
  ];  

  # ==========================================
  # 2. 网络与主机名
  # ==========================================

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    firewall.checkReversePath = "loose";
  };

  # ==========================================
  # 3. 时区与系统语言和输入法
  # ==========================================

  time.timeZone = "Asia/Shanghai";

  i18n = {
    defaultLocale = "zh_CN.UTF-8";
    supportedLocales = [
      "zh_CN.UTF-8/UTF-8"
      "en_US.UTF-8/UTF-8"
    ];
    extraLocaleSettings = {
      LC_ADDRESS = "zh_CN.UTF-8";
      LC_IDENTIFICATION = "zh_CN.UTF-8";
      LC_MEASUREMENT = "zh_CN.UTF-8";
      LC_MONETARY = "zh_CN.UTF-8";
      LC_NAME = "zh_CN.UTF-8";
      LC_NUMERIC = "zh_CN.UTF-8";
      LC_PAPER = "zh_CN.UTF-8";
      LC_TELEPHONE = "zh_CN.UTF-8";
      LC_TIME = "zh_CN.UTF-8";
    };
  };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-gtk
        qt6Packages.fcitx5-chinese-addons
      ];
    };
  };

  # ==========================================
  # 4. 用户与系统基础
  # ==========================================

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ]; 
  };
  
  zramSwap.enable = true;

  # ==========================================
  # 5. Nix 包管理器与镜像源
  # ==========================================

  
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
  
  fonts = {
    fontconfig.enable = true;
    packages = with pkgs; [
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];
  };

  # ==========================================
  # 6. NVIDIA 显卡与图形驱动
  # ==========================================

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [ nvidia-vaapi-driver ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };
  
  # ==========================================
  # 7. 音频系统（PipeWire）
  # ==========================================

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  # ==========================================
  # 8. 桌面环境与图形登录
  # ==========================================

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.noctalia-greeter.enableGnomeKeyring = true;

  programs.xwayland.enable = true;
  programs.niri.enable = true;

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "user" ];

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };

    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
  };

  # ==========================================
  # 9. 磁盘管理与自动挂载
  # ==========================================

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.fstrim.enable = true;

  fileSystems."/".options = [ "noatime" ];
    
  fileSystems."/mnt/fedora" = {
    device = "/dev/disk/by-uuid/66271bdb-4b3e-4a88-8093-c309a155b8be";
    fsType = "btrfs";
    options = [ "defaults" "nofail" "x-gvfs-show" "noatime" ];
  };

  fileSystems."/mnt/data1" = {
    device = "/dev/disk/by-uuid/05f970c5-9eda-48c6-b29a-38850eece9a8";
    fsType = "ext4";
    options = [ "defaults" "nofail" "x-gvfs-show" ];
  };

  fileSystems."/mnt/data2" = {
    device = "/dev/disk/by-uuid/9ecf3105-2f63-490b-b1b5-655d22b5b5fb";
    fsType = "ext4";
    options = [ "defaults" "nofail" "x-gvfs-show" ];
  };

  # ==========================================
  # 10. 应用
  # ==========================================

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

  # ==========================================
  # 11. 系统级软件包
  # ==========================================

  environment.systemPackages = with pkgs; [
    nano
    gparted
  ];

  # ==========================================
  # 12. 系统状态版本
  # ==========================================

  # 保持初次安装时的版本，不要随系统升级而修改
  system.stateVersion = "26.11";
}
