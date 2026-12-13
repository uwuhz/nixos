{ pkgs, ... }: {
  # ============ 1. 用户基础信息 ============
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  # ============ 2. 环境变量与语言 ============
  home.sessionVariables = {
    XMODIFIERS = "@im=fcitx";         # 供 XWayland 应用兜底
    SDL_IM_MODULE = "fcitx";
  };

  home.language = {
    base = "zh_CN.UTF-8";
    messages = "zh_CN.UTF-8";
    ctype = "zh_CN.UTF-8";
  };

  # ============ 3. 桌面与光标 ============
  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
    gtk.enable = true;
  };

  xdg.configFile."niri/config.kdl".text = ''
    spawn-at-startup "fcitx5" "-d"
    spawn-at-startup "noctalia"

    input {
        keyboard {
            xkb {
                layout "us"
            }
        }
    }

    binds {
        Mod+Return { spawn "alacritty"; }
        Mod+D { spawn "fuzzel"; }
        Mod+Shift+E { quit; }
    }
  '';

  # 修复 btop 和 yazi 的启动方式与图标
  xdg.desktopEntries = {
    btop = {
      name = "btop";
      genericName = "System Monitor";
      exec = "alacritty -e btop";
      tryExec = "btop";
      icon = "btop";
      terminal = false;
      categories = [ "System" "Monitor" ];
    };

    yazi = {
      name = "Yazi";
      genericName = "File Manager";
      exec = "alacritty -e yazi %f";
      tryExec = "yazi";
      icon = "yazi";
      terminal = false;
      categories = [ "System" "FileManager" "FileTools" "ConsoleOnly" ];
    };
  };
    
  # ============ 4. 声明式软件配置 ============
  programs.git = {
    enable = true;
    settings.user = {
      name = "uwuhz";
      email = "350775536@qq.com";
    };
  };

  programs.thunderbird = {
    enable = true;
    profiles.default = {
      isDefault = true;
      withExternalGnupg = true;
    };
  };

  services.udiskie = {
    enable = true;
    automount = true;
  };

  # ============ 5. 用户级软件包 ============
  home.packages = with pkgs; [
    # 系统工具
    btop
    fastfetch
    yazi
       
    
    # 终端与启动器
    alacritty
    fuzzel
    
    # 图形应用
    mousepad
    thunar
    firefox
    vlc
    splayer-next
    noctalia
    
    # 字体
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

  xdg.mimeApps = {
  enable = true;
  defaultApplications = {
    "text/plain" = "org.xfce.mousepad.desktop";
  };
};

}
