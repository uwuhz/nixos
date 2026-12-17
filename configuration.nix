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


  # ==========================================
  # 2. 网络与主机名
  # ==========================================

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };


  # ==========================================
  # 3. 时区与系统语言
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


  # ==========================================
  # 4. 用户与系统基础
  # ==========================================
   
  nix.settings.trusted-users = [ "root" "user" ];

  users.users.user = {
    isNormalUser = true;

    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  # 启用 ZRAM 内存压缩
  zramSwap.enable = true;


  # ==========================================
  # 5. Nix 包管理器与镜像源
  # ==========================================

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    substituters = [
      # 中国科学技术大学镜像
      "https://mirrors.ustc.edu.cn/nix-channels/store"

      # 清华大学镜像
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"

      # 官方缓存
      "https://cache.nixos.org"
    ];
  };

  # 允许安装非自由软件
  nixpkgs.config.allowUnfree = true;


  # ==========================================
  # 6. NVIDIA 显卡与图形驱动
  # ==========================================

  hardware.graphics = {
    enable = true;

    # Steam 等 32 位程序需要
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Wayland / DRM KMS 支持
    modesetting.enable = true;

    # GTX 1080 Ti（Pascal）使用闭源内核模块
    open = false;

    # NVIDIA 控制面板
    nvidiaSettings = true;

    # GTX 1080 Ti 使用 580 长期支持驱动
    branch = "legacy_580";
  };

  boot.kernelParams = [
    "quiet"
    "udev_log_level=3"
  ];

  # NVIDIA VA-API 视频解码环境
  environment.variables = {
    LIBVA_DRIVER_NAME = "nvidia";

    # Firefox 使用 NVIDIA VA-API 时需要注意的兼容性设置。
    # 此设置会关闭 Firefox RDD 沙箱，存在安全性取舍。
    MOZ_DISABLE_RDD_SANDBOX = "1";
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

  # Niri Wayland 窗口管理器
  programs.niri.enable = true;

  # XWayland 兼容支持
  programs.xwayland.enable = true;

  # Noctalia 图形登录界面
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
  # 9. 输入法（Fcitx5）
  # ==========================================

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
  # 10. 网络代理（Clash Verge）
  # ==========================================

  programs.clash-verge = {
    enable = true;

    # 启用 Service Mode
    serviceMode = true;

    # 不随系统自动启动
    autoStart = false;
  };


  # ==========================================
  # 11. 磁盘管理与自动挂载
  # ==========================================

  # GVFS：文件管理器虚拟文件系统支持
  services.gvfs.enable = true;

  # UDisks2：磁盘设备管理
  services.udisks2.enable = true;

  # 每周执行 SSD TRIM
  services.fstrim.enable = true;

  # 系统根分区
  fileSystems."/".options = [
    "noatime"
  ];

  # Fedora 分区（Btrfs）
  fileSystems."/mnt/fedora" = {
    device = "/dev/disk/by-uuid/66271bdb-4b3e-4a88-8093-c309a155b8be";
    fsType = "btrfs";

    options = [
      "defaults"
      "nofail"
      "x-gvfs-show"
      "noatime"
    ];
  };

  # 数据分区 1（EXT4）
  fileSystems."/mnt/data1" = {
    device = "/dev/disk/by-uuid/05f970c5-9eda-48c6-b29a-38850eece9a8";
    fsType = "ext4";

    options = [
      "defaults"
      "nofail"
      "x-gvfs-show"
    ];
  };

  # 数据分区 2（EXT4）
  fileSystems."/mnt/data2" = {
    device = "/dev/disk/by-uuid/9ecf3105-2f63-490b-b1b5-655d22b5b5fb";
    fsType = "ext4";

    options = [
      "defaults"
      "nofail"
      "x-gvfs-show"
    ];
  };


  # ==========================================
  # 12. 容器与应用兼容
  # ==========================================

  # Linyaps 应用运行环境
  services.linyaps.enable = true;


  # ==========================================
  # 13. 游戏平台（Steam）
  # ==========================================

  programs.steam = {
    enable = true;

    # Steam Remote Play 防火墙支持
    remotePlay.openFirewall = true;

    # 不运行专用游戏服务器时无需开放端口
    dedicatedServer.openFirewall = false;
  };


  # ==========================================
  # 14. 系统级软件包
  # ==========================================

  environment.systemPackages = with pkgs; [
    nano
  ];


  # ==========================================
  # 15. 系统状态版本
  # ==========================================

  # 保持初次安装时的版本，不要随系统升级而修改
  system.stateVersion = "26.11";
}

