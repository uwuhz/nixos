{ pkgs, ... }: {
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  home.sessionVariables = {
    XMODIFIERS = "@im=fcitx";
    SDL_IM_MODULE = "fcitx";
  };

  home.language = {
    base = "zh_CN.UTF-8";
    messages = "zh_CN.UTF-8";
    ctype = "zh_CN.UTF-8";
  };

  xdg.configFile."niri/config.kdl".text = ''
    spawn-at-startup "fcitx5" "-d"
    
    # 启动 Noctalia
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

     # --- 配置 Noctalia 自启动 ---
  systemd.user.services.noctalia = {
    Unit = {
      Description = "Noctalia Shell";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.noctalia}/bin/noctalia";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  }; 
  
    # 声明式管理 Git 配置（替换成你的名字和邮箱）
  programs.git = {
  enable = true;
  settings.user = {
    name = "zw";
    email = "350775536@qq.com";
  };
};
 
  home.packages = with pkgs; [
    btop
    git
    alacritty
    fuzzel
    fastfetch
    yazi
    thunar
    firefox
    vlc
    splayer-next



    noto-fonts-cjk-sans  # 谷歌思源黑体（解决中文乱码）
    noto-fonts-color-emoji     # Emoji 表情支持
    (nerd-fonts.jetbrains-mono) # 带图标的终端字体，很好用
  ];

  
}
