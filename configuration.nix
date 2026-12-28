{ config, pkgs, ... }:

{
  # ── 用户 ──────────────────────────────────────────
  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
    hashedPasswordFile = config.security.nix-secrets.secrets.user-password.path;
  };

  security.nix-secrets = {
    enable = true;
    storage = ./secrets;
    identityPaths = [
      "/home/user/.ssh/id_ed25519_age"
    ];

    recipientAliases.user = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKwtBJ+bqlEiGPc0h0xDUIfijA6WSpQTZfBFbrg3dAq1" ;

    secrets.user-password = {
      neededForUsers = true;
      recipients = [ "user" ];
    };
  };

  zramSwap.enable = true;

  # ── Nix 包管理器 ──────────────────────────────────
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
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  };
  nixpkgs.config.allowUnfree = true;

  # ── 启动 ──────────────────────────────────────────
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10;
    };
    efi.canTouchEfiVariables = true;
  };
  boot.kernelParams = [ "quiet" "udev.log_level=3" ];

  # ── 硬件：Nvidia ──────────────────────────────────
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

  # ── 存储 / 文件系统 ──────────────────────────────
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

  # ── 网络 ──────────────────────────────────────────
  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    firewall = {
      checkReversePath = "loose";
      trustedInterfaces = [ "Mihomo" ];
      extraReversePathFilterRules = ''
        iifname { "Mihomo", "Meta" } accept comment "trusted clash tun interface"
      '';   
    };
  };

  # ── 音频 ──────────────────────────────────────────
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
  };

  # ── 桌面：portal / keyring / 合成器 / 登录管理器 ──
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];

    config = {
      common.default = "gtk";
      niri = {
        default = [ "gnome" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = "gtk";
        "org.freedesktop.impl.portal.ScreenCast" = "gnome";
      };
    };
  };

  services.gnome = {
    gnome-keyring.enable = true;
    gcr-ssh-agent.enable = true;
  };

  security.pam.services.noctalia-greeter.enableGnomeKeyring = true;

  programs.xwayland.enable = true;

  programs.niri = {
    enable = true;
  };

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

  # ── 时区 / 语言 / 输入法 ─────────────────────────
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

  # ── 系统级字体 ────────────────────────────────────
  fonts = {
    fontconfig.enable = true;
    packages = with pkgs; [
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];
  };

  # ── 系统级应用 ────────────────────────────────────
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = false;
  };

  programs.clash-verge-rev = {
    enable = true;
    serviceMode = true;  # 启用服务模式，这是 TUN 模式和自动启动所必需的[reference:3]
    tunMode = true;      # 如果需要 TUN 模式，则开启
    autoStart = true;    # 可选：开机自动启动
  };
  
  # ── 系统状态版本 ──────────────────────────────────
  system.stateVersion = "26.11";
}
