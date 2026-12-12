{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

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

  users.users.user = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
    password = "zzz";
  };

  zramSwap.enable = true;

  # 镜像源配置
    nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [
      "https://mirrors.ustc.edu.cn/nix-channels/store"     # 中科大源（优先）
      "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store" # 清华源（备用）
      "https://cache.nixos.org"                            # 官方源（兜底）
    ];
    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
    ];
  }; 

  nixpkgs.config.allowUnfree = true;

  # 显卡配置
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };

  # 音频配置（使用 PipeWire 替代 PulseAudio）
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # 桌面环境与输入法
  programs.niri.enable = true;
  
  # --- 配置图形登录界面 (greetd) ---
  services.greetd = {
    enable = true;
    settings = {
      # 默认会话：使用 tuigreet 作为图形登录界面
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd niri-session";
        user = "greeter";
    };
   };
  };

  # 启用 Clash Verge 服务
  programs.clash-verge = {
    enable = true;
    serviceMode = true; # 必须开启服务模式，为 TUN 模式提供必要的权限
    tunMode = true;     # 启用 TUN 模式（透明代理），按需开启
    autoStart = false;   # 开机自启
  };
 
  networking.firewall = {
  trustedInterfaces = [ "Mihomo" ]; # 信任 Clash 的虚拟网卡
  extraReversePathFilterRules = ''
    iifname { "Mihomo" } accept comment "trusted interface"
  '';
};  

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

  environment.systemPackages = with pkgs; [
    networkmanager
    nano
    tuigreet    
  ];

  system.stateVersion = "26.11";
}
