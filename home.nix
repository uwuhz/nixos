{ config, pkgs, ... }:

{
  # 用户级配置；系统服务、驱动和系统字体由 configuration.nix 管理。
  # ==========================================
  # 1. 用户基础信息
  # ==========================================

  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";


  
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

    // 所有窗口透明度
    window-rule {
        opacity 0.92
    }

    // 快捷键绑定
    binds {
        // 快捷键概览
        Mod+Shift+Slash { show-hotkey-overlay; }

        // 退出 Niri
        Mod+Shift+E { quit; }

        // 关闭窗口
        Mod+Q { close-window; }

        // 焦点切换列
        Mod+Left  { focus-column-left; }
        Mod+Right { focus-column-right; }

        // 移动列
        Mod+Ctrl+Left  { move-column-left; }
        Mod+Ctrl+Right { move-column-right; }

        // 切换工作区
        Mod+Page_Down { focus-workspace-down; }
        Mod+Page_Up   { focus-workspace-up; }

        // 移动列到工作区
        Mod+Ctrl+Page_Down { move-column-to-workspace-down; }
        Mod+Ctrl+Page_Up   { move-column-to-workspace-up; }

        // 切换列预设宽度
        Mod+R { switch-preset-column-width; }

        // 最大化列/窗口
        Mod+F { maximize-column; }

        // 窗口靠左 / 靠右（consume / expel）
        Mod+BracketLeft  { consume-or-expel-window-left; }
        Mod+BracketRight { consume-or-expel-window-right; }

        // 切换浮动/平铺
        Mod+V       { toggle-window-floating; }
        Mod+Shift+V { switch-focus-between-floating-and-tiling; }

        // 窗口概览
        Mod+O { toggle-overview; }

        // 打开kitty 
        Mod+Return { spawn "kitty"; }

        // 打开yazi
        Mod+T { spawn "kitty" "yazi"; }

        // 打开Firefox
        Mod+M {
            spawn "firefox";
        }

        // 打开或关闭 Noctalia 启动器
        Mod+D {
            spawn "noctalia" "msg" "panel-toggle" "launcher";
        }

        // 全屏窗口
        Mod+Shift+F { fullscreen-window; }

        // 列居中
        Mod+C { center-column; }

        // Noctalia 控制中心
        Mod+S {
            spawn "noctalia" "msg" "panel-toggle" "control-center";
        }

        // 打开或关闭 Noctalia 壁纸选择器
        Mod+W {
        spawn-sh "noctalia msg panel-toggle wallpaper";
        }

        // 锁屏
        Mod+Alt+L { spawn "loginctl" "lock-session"; }

        // 切换快捷键抑制
        Mod+Escape { toggle-keyboard-shortcuts-inhibit; }
            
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
  xdg.mimeApps.defaultApplications = {
    "text/plain" = "org.xfce.mousepad.desktop";
    "text/markdown" = "org.xfce.mousepad.desktop";
    "x-scheme-handler/http" = "firefox.desktop";
    "x-scheme-handler/https" = "firefox.desktop";
    "video/*" = "vlc.desktop";
    "audio/*" = "splayer-next.desktop";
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
  programs.noctalia = {
    enable = true;
    settings = ./noctalia/config.toml;
  };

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
 
  
  programs.firefox = {
  enable = true;
  policies = {
    ExtensionSettings = {
      "uBlock0@raymondhill.net" = {
        installation_mode = "force_installed";
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
      };
    };
    PasswordManagerEnabled = false;   # 禁用内置密码管理器
  };

  profiles.default = {
    isDefault = true;
    settings = {
      # user.js 偏好
      "browser.tabs.loadInBackground" = true;
      "gfx.webrender.all" = true;
    };
  };
};

  # cava
  programs.cava = {
    enable = true;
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
        source = "$HOME/.config/fastfetch/logo.png";
        width = 36;
        height = 18;
        padding = { top = 1; left =2; right = 5; };
      };
        
     display = {
        separator = "  ";
        key.width = 10;
        color = {
          keys = "magenta";
          output = "yellow";
          title = "cyan";
        };
      };

      modules = [
        {
          type = "os";
          key = "  OS";
          keyColor = "magenta";
          outputColor = "magenta";
          format = "{name} {version} ({codename}) {arch}";
        }
        {
          type = "kernel";
          key = "├  KER";
          keyColor = "magenta";
          outputColor = "magenta";
          format = "{sysname} {release}";
        }
        {
          type = "packages";
          key = "├ 󰏖 PAK";
          keyColor = "magenta";
          outputColor = "magenta";
          format = "{all}";
        }
        {
          type = "title";
          key = "└  USR";
          keyColor = "magenta";
          outputColor = "magenta";
          format = "{user-name}@{host-name}";
        }

        "break"

        # --------------------------
        # 桌面环境
        # --------------------------
        {
          type = "wm";
          key = "WM";
          keyColor = "yellow";
          outputColor = "yellow";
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
          keyColor = "cyan";
          outputColor = "cyan";
          format = "{name} ({version})";
        }
        {
          type = "cpu";
          key = "├ 󰻠 CPU";
          keyColor = "cyan";
          outputColor = "cyan";
          format = "{name} ({cores-logical}) @ {freq-max}";
        }
        {
          type = "memory";
          key = "├ 󰍛 MEM";
          keyColor = "cyan";
          outputColor = "cyan";
          format = "{used} / {total} ({percentage})";
        }
        
        {
          type = "gpu";
          key = "├ 󰢮 GPU";
          keyColor = "cyan";
          outputColor = "cyan";
          format = "{name}";
        }
        {
          type = "display";
          key = "├ 󰍹 MON";
          keyColor = "cyan";
          outputColor = "cyan";
          format = "{name} {width}x{height}@{refresh-rate}";
        }
        {
          type = "disk";
          key = "├ 󰋊 DIS";
          keyColor = "cyan";
          outputColor = "cyan";
          folders = "/";
          format = "{size-used} / {size-total} ({size-percentage}) - {filesystem}";
        }
        
        "break"

        # --------------------------
        # 终端色板
        # --------------------------
        {
          type = "colors";
          key = " ";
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
    qq
    wechat
    vlc
    splayer-next
    telegram-desktop
    qbittorrent
    onlyoffice-desktopeditors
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
