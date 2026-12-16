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
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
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
        // 打开kitty 终端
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
      size = 13.5;
    };

    settings = {
      background_opacity = "0.75";   # 数值范围 0.0 ~ 1.0，1.0 为完全不透明
      dynamic_background_opacity = true;  # 允许运行时动态调整透明度（如用快捷键）[reference:1]
      background_blur = 5;          # 可选：背景模糊效果（部分合成器支持）[reference:2] 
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
        type = "kitty-direct";
        source = "~/.config/fastfetch/logo.png";
        width = 36;
        height = 18;
        padding = { top = 1; left =2; right = 5; };
      };
        
     display = {
        separator = "  ";
        key.width = 10;
        color = {
          keys = "magenta";
          output = "white";
          title = "cyan";
        };
      };

      modules = [
        {
          type = "os";
          key = "  OS";
          format = "{name} {version} ({codename}) {arch}";
        }
        {
          type = "kernel";
          key = "├  KER";
          format = "{sysname} {release}";
        }
        {
          type = "packages";
          key = "├ 󰏖 PAK";
          format = "{all}";
        }
        {
          type = "title";
          key = "└  USR";
          format = "{user-name}@{host-name}";
        }

        "break"

        # --------------------------
        # 桌面环境
        # --------------------------
        {
          type = "wm";
          key = "WM";
          keycolor = "yellow";
          outputcolor = "yellow";
          format = "{pretty-name} {version} ({protocol})";
        }
        {
          type = "shell";
          key = "├ 󰆍 SHE";
          keyColor = "yellow";
          outputColor = "yellow";

          format = "{pretty-name} {version}";
        }
        {
          type = "terminal";
          key = "├  TER";
          keyColor = "yellow";
          outputColor = "yellow";
          format = "{pretty-name} {version}";
        }
        {
          type = "terminalfont";
          key = "└ 󰛖 TFO";
          keyColor = "yellow";
          outputColor = "yellow";
          format = "{name} ({size}pt)";
        }

        "break"

        # --------------------------
        # 硬件信息
        # --------------------------
        {
          type = "host";
          key = "PC";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          format = "{name} ({version})";
        }
        {
          type = "cpu";
          key = "├ 󰻠 CPU";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          format = "{name} ({cores-logical}) @ {freq-max}";
        }
        {
          type = "memory";
          key = "├ 󰍛 MEM";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          format = "{used} / {total} ({percentage})";
        }
        {
          type = "swap";
          key = "├ 󰓡 SWP";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          format = "{used} / {total} ({percentage})";
        }
        {
          type = "gpu";
          key = "├ 󰢮 GPU";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          format = "{name}";
        }
        {
          type = "display";
          key = "├ 󰍹 MON";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          format = "{name} {width}x{height}@{refresh-rate}";
        }
        {
          type = "disk";
          key = "├ 󰋊 DIS";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          folders = "/";
          format = "{size-used} / {size-total} ({size-percentage}) - {filesystem}";
        }
        {
          type = "disk";
          key = "└ 󰋊 DIS";
          keyColor = "#F28AB2";
          outputColor = "#F28AB2";
          folders = "/mnt/fedora";
          format = "{size-used} / {size-total} ({size-percentage}) - {filesystem}";
        }

        "break"

        # --------------------------
        # 终端色板
        # --------------------------
        {
          type = "colors";
          key = "";
          symbol = "block";
        }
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
    splayer-next
    telegram-desktop
    qbittorrent
    onlyoffice-desktopeditors

    # 字体
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

   fonts.fontconfig = {
      enable = true;
      defaultFonts = {
        serif = [ "Noto Serif CJK SC" ];
        sansSerif = [ "Noto Sans CJK SC" "JetBrainsMono Nerd Font" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };  
  
  # ==========================================
  # 10. 外部设备自动挂载
  # ==========================================

  services.udiskie = {
    enable = true;
    automount = true;
  };
}

