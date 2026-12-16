{config, pkgs, ... }:

{
  # ==========================================
  # 1. 用户基础信息
  # ==========================================

  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";


  # ==========================================
  # 2. 系统语言与输入法环境
  # ==========================================

  home.language = {
    base = "zh_CN.UTF-8";
    messages = "zh_CN.UTF-8";
    ctype = "zh_CN.UTF-8";
  };

  home.sessionVariables = {
    # Fcitx5 输入法环境变量
    XMODIFIERS = "@im=fcitx";
    SDL_IM_MODULE = "fcitx";
  };


  # ==========================================
  # 3. 桌面环境与光标
  # ==========================================

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
    gtk.enable = true;
  };


  # ==========================================
  # 4. Niri 窗口管理器
  # ==========================================
   
    
  xdg.configFile."niri/config.kdl".text = ''
    spawn-at-startup "fcitx5" "-d"
    spawn-at-startup "noctalia"

    // 键盘布局
    input {
        keyboard {
            xkb {
                layout "us"
            }
        }
    }

    // 快捷键绑定
    binds {
        // 打开 Kitty 终端
        Mod+Return { spawn "kitty"; }

        // 打开或关闭 Noctalia 启动器
        Mod+D {
            spawn "noctalia" "msg" "panel-toggle" "launcher";
        }

        // 退出 Niri
        Mod+Shift+E { quit; }

        // 区域截图
        Mod+Shift+S hotkey-overlay-title="Region Screenshot" {
            spawn "noctalia" "msg" "screenshot-region";
        }

        // 全屏截图
        Mod+Shift+W hotkey-overlay-title="Fullscreen Screenshot" {
            spawn "noctalia" "msg" "screenshot-fullscreen";
        }
    }
  '';
  
  
  # ==========================================
  # 5. 桌面应用与文件关联
  # ==========================================

  # MusicFox 桌面启动项
  xdg.desktopEntries.musicfox = {
    name = "MusicFox";
    genericName = "网易云音乐";
    comment = "终端网易云音乐播放器";
    exec = "${pkgs.kitty}/bin/kitty -e ${pkgs.go-musicfox}/bin/musicfox";
    icon = "netease-cloud-music";
    terminal = false;
    categories = [
      "AudioVideo"
      "Player"
    ];
  };

  # 文件默认打开方式
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/plain" = "org.xfce.mousepad.desktop";
    };
  };

  # 允许 Home Manager 覆盖已有配置文件
  xdg.configFile = {
    "mimeapps.list".force = true;
    "fastfetch/config.jsonc".force = true;
    "kitty/kitty.conf".force = true;
  };


  # ==========================================
  # 6. Git 配置
  # ==========================================

  programs.git = {
    enable = true;
    settings.user = {
      name = "uwuhz";
      email = "350775536@qq.com";
    };
  };


  # ==========================================
  # 7. 桌面程序配置
  # ==========================================

  # Noctalia 桌面 shell
  programs.noctalia.enable = true;

  # OBS Studio
  programs.obs-studio.enable = true;

  # Thunderbird 邮件客户端
  programs.thunderbird = {
    enable = true;
    profiles.default = {
      isDefault = true;
      withExternalGnupg = true;
    };
  };

  # Kitty 终端
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
  };


  # ==========================================
  # 8. Fastfetch 系统信息
  # ==========================================
  
  # 确保 XDG 目录由 Home Manager 管理
  xdg.enable = true;

  # 把 git 仓库里的源文件部署到 ~/.config/fastfetch/logo.png
  xdg.configFile."fastfetch/logo.png".source = ./assets/nixos-girl.png;

  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "kitty";
        source = "${config.xdg.configHome}/fastfetch/logo.png";
        width = 38;
        height = 26;
        preserveAspectRatio = true;
        padding = { top = 1; right = 4; };
      };
        
     display = {
        separator = "  ";
        key.width = 6;

        color = {
          keys = "#d3869b";
          output = "#ebdbb2";
          title = "#d3869b";
        };
      };

      modules = [
        # 第一组
      { type = "os";       key = "│ OS";  format = "{name} {version} ({arch})"; }
      { type = "kernel";   key = "├ KER"; format = "{release}"; }
      { type = "packages"; key = "├ PAK"; format = "{all}"; }
      { type = "title";    key = "└ USR"; format = "{user}@{hostname}"; }
      "break"

      # 第二组
      { type = "wm";           key = "│ WM";  format = "{name} {version} ({protocol})"; }
      { type = "shell";        key = "├ SHE"; format = "{name} {version}"; }
      { type = "terminal";     key = "├ TER"; format = "{name} {version}"; }
      { type = "terminalfont"; key = "└ TFO"; format = "{name} ({size})"; }
      "break"

      # 第三组
      { type = "host";   key = "│ PC";  format = "{name} ({version})"; }
      { type = "cpu";    key = "├ CPU"; format = "{name} ({cores}) @ {freq}"; }
      { type = "memory"; key = "├ MEM"; format = "{used} / {total} ({percentage})"; }
      { type = "swap";   key = "├ SWP"; format = "{used} / {total} ({percentage})"; }
      { type = "gpu";    key = "├ GPU"; format = "{name}"; }
      { type = "monitor";key = "├ MON"; format = "{name} {width}x{height}@{refreshRate}"; }
      { type = "disk";   key = "└ DIS"; format = "{filesystem} {used} / {total} ({percentage}) - {mountpoint}"; }

      "break"
      "colors"
    ];
  };
};


  # ==========================================
  # 9. 用户级软件包
  # ==========================================

  home.packages = with pkgs; [

    # 系统工具
    btop
    yazi

    
    # 图形应用
    mousepad
    firefox
    vlc
    go-musicfox
    telegram-desktop
    qbittorrent
    onlyoffice-desktopeditors

    # 字体
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

  
  # ==========================================
  # 10. 外部设备自动挂载
  # ==========================================

  services.udiskie = {
    enable = true;
    automount = true;
  };
}

