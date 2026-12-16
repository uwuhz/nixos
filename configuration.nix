{ config, pkgs, ... }:

{
  # ============ 1. 启动与引导 ============
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;

  # ============ 2. 网络与主机名 ============
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # ============ 3. 时区与语言 ============
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "zh_CN.UTF-8";
  i18n.supportedLocales = [
    "zh_CN.UTF-8/UTF-8"
    "en_US.UTF-8/UTF-8"
  ];
  i18n.extraLocaleSettings = {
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

  # ============ 4. 用户与系统基础 ============
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
  };

  zramSwap.enable = true; # 内存压缩

  # ============ 5. Nix 守护进程与镜像源 ============
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [
      "https://mirrors.ustc.edu.cn/nix-channels/store"         # 中科大源（优先）
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" # 清华源（备用）
      "https://cache.nixos.org"                                # 官方源（兜底）
    ];
    trusted-users = [ "user" ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };

  nixpkgs.config.allowUnfree = true;

  # ============ 6. 硬件与显卡 ============
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [ nvidia-vaapi-driver ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;                       # Pascal（1080Ti）必须使用闭源内核模块
    nvidiaSettings = true;
    branch = "legacy_580";            # 1080Ti 锁定 580 驱动
  };

  boot.kernelParams = [ "nvidia-drm.modeset=1" "quiet" "udev_log_level=3" ];
      
  # NVIDIA VA-API（主要用于 Firefox 硬件解码）                                  
  environment.variables = {
    LIBVA_DRIVER_NAME = "nvidia";
    MOZ_DISABLE_RDD_SANDBOX = "1";      # Firefox 使用 nvidia-vaapi-driver 所必需
  };  

  # ============ 7. 音频系统 (PipeWire) ============
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ============ 8. 桌面环境与登录 ============
  programs.niri.enable = true;
  programs.xwayland.enable = true;

  # 启用 Noctalia Greeter 图形登录界面
  services.displayManager.noctalia-greeter = {
    enable = true;
    cursorTheme = {   
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
    };
  };

  # 输入法
  i18n.inputMethod = {
    type = "fcitx5";
    enable = true;
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-gtk
        qt6Packages.fcitx5-chinese-addons
      ];
    };
  };

  # ============ 9. 代理工具 (Clash Verge) ============
  programs.clash-verge = {
    enable = true;
    serviceMode = true;                  # Service Mode 已包含 TUN 所需能力
    autoStart = false;
  };

  # ============ 10. 磁盘挂载与自动挂载 ============
 
  # 启用后台服务，以便文件管理器识别和挂载磁盘
  services.gvfs.enable = true;      # 虚拟文件系统支持
  services.udisks2.enable = true;   # 磁盘设备交互服务

  # 启用每周一次的 SSD TRIM
  services.fstrim.enable = true;  # NixOS 默认已启用，但明确写出更清晰

  # （可选）自定义 TRIM 的执行周期
  services.fstrim.interval = "weekly"; # 默认值即为 "weekly"

  # 系统盘（NVMe SSD）：启用 noatime 减少写入，并确保定时 TRIM
  fileSystems."/".options = [ "defaults" "noatime" ];
  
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

  # ============ 11. 系统级软件包 ============
  environment.systemPackages = with pkgs; [
    nano
  ];

  # configuration.nix
  services.linyaps.enable = true;

  programs.steam = {
  enable = true;
  remotePlay.openFirewall = true; # 按需开启
  dedicatedServer.openFirewall = true; # 按需开启
};
    
  # ============ 12. 系统状态版本 ============
  system.stateVersion = "26.11";
}
