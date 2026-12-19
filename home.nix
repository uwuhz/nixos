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
        // 显示快捷键帮助
        Mod+Shift+Slash { show-hotkey-overlay; }

        // 退出 Niri
        Mod+Shift+E hotkey-overlay-title="退出 Niri" {
            quit;
        }

        // 锁定屏幕
        Mod+Alt+L hotkey-overlay-title="锁定屏幕" {
            spawn "loginctl" "lock-session";
        }

        // 切换快捷键抑制
        Mod+Escape hotkey-overlay-title="切换快捷键抑制" {
            toggle-keyboard-shortcuts-inhibit;
        }


        // --------------------------------------
        // 窗口管理
        // --------------------------------------

        // 关闭当前窗口
        Mod+Q hotkey-overlay-title="关闭当前窗口" {
            close-window;
        }

        // 最大化当前列
        Mod+F hotkey-overlay-title="最大化当前列" {
            maximize-column;
        }

        // 切换窗口浮动和平铺
        Mod+V hotkey-overlay-title="切换浮动与平铺" {
            toggle-window-floating;
        }

        // 在浮动窗口和平铺窗口之间切换焦点
        Mod+Shift+V hotkey-overlay-title="切换浮动与平铺窗口焦点" {
            switch-focus-between-floating-and-tiling;
        }

        // 打开或关闭窗口概览
        Mod+O hotkey-overlay-title="窗口概览" {
            toggle-overview;
        }

        // 当前列居中
        Mod+C hotkey-overlay-title="居中当前列" {
            center-column;
        }

        // 切换列宽预设
        Mod+R hotkey-overlay-title="切换列宽预设" {
            switch-preset-column-width;
        }

        // 窗口向左靠拢或移出
        Mod+BracketLeft hotkey-overlay-title="向左调整窗口位置" {
            consume-or-expel-window-left;
        }

        // 窗口向右靠拢或移出
        Mod+BracketRight hotkey-overlay-title="向右调整窗口位置" {
            consume-or-expel-window-right;
        }


        // --------------------------------------
        // 窗口焦点切换
        // --------------------------------------

        // 聚焦左侧列
        Mod+Left hotkey-overlay-title="聚焦左侧窗口列" {
            focus-column-left;
        }

        // 聚焦右侧列
        Mod+Right hotkey-overlay-title="聚焦右侧窗口列" {
            focus-column-right;
        }


        // --------------------------------------
        // 窗口移动
        // --------------------------------------

        // 当前列向左移动
        Mod+Ctrl+Left hotkey-overlay-title="向左移动当前列" {
            move-column-left;
        }

        // 当前列向右移动
        Mod+Ctrl+Right hotkey-overlay-title="向右移动当前列" {
            move-column-right;
        }


        // --------------------------------------
        // 工作区切换
        // --------------------------------------

        // 切换到下一个工作区
        Mod+Page_Down hotkey-overlay-title="切换到下一个工作区" {
            focus-workspace-down;
        }

        // 切换到上一个工作区
        Mod+Page_Up hotkey-overlay-title="切换到上一个工作区" {
            focus-workspace-up;
        }

        // 将当前列移动到下一个工作区
        Mod+Ctrl+Page_Down hotkey-overlay-title="将当前列移动到下一个工作区" {
            move-column-to-workspace-down;
        }

        // 将当前列移动到上一个工作区
        Mod+Ctrl+Page_Up hotkey-overlay-title="将当前列移动到上一个工作区" {
            move-column-to-workspace-up;
        }


        // --------------------------------------
        // 应用程序启动
        // --------------------------------------

        // 打开 Kitty 终端
        Mod+Return hotkey-overlay-title="打开终端 Kitty" {
            spawn "kitty";
        }

        // 打开 Yazi 文件管理器
        Mod+T hotkey-overlay-title="打开文件管理器 Yazi" {
            spawn "kitty" "yazi";
        }

        // 打开 Firefox 浏览器
        Mod+M hotkey-overlay-title="打开 Firefox 浏览器" {
            spawn "firefox";
        }

        // 打开或关闭 Noctalia 应用启动器
        Mod+D hotkey-overlay-title="打开应用启动器" {
            spawn "noctalia" "msg" "panel-toggle" "launcher";
        }


        // --------------------------------------
        // Noctalia 桌面控制
        // --------------------------------------

        // 打开或关闭控制中心
        Mod+S hotkey-overlay-title="打开控制中心" {
            spawn "noctalia" "msg" "panel-toggle" "control-center";
        }

        // 打开或关闭壁纸选择器
        Mod+W hotkey-overlay-title="打开壁纸选择器" {
            spawn-sh "noctalia msg panel-toggle wallpaper";
        }


        // --------------------------------------
        // 全屏与截图
        // --------------------------------------

        // 切换全屏
        Mod+Shift+F hotkey-overlay-title="切换全屏模式" {
            fullscreen-window;
        }

        // 区域截图
        Mod+Shift+S hotkey-overlay-title="区域截图" {
            spawn "noctalia" "msg" "screenshot-region";
        }

        // 全屏截图
        Mod+Shift+W hotkey-overlay-title="全屏截图" {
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
    firefox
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
