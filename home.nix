{ config, pkgs, inputs, ... }:

{
  # ── 用户基础信息 ──────────────────────────────────
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
       AddKeysToAgent = "yes";
       IdentityFile = [ "~/.ssh/id_ed25519_age" ];
       IdentitiesOnly = "yes";
      };

      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = [ "~/.ssh/id_ed25519_age" ];
        IdentitiesOnly = "yes";
      };
    };
  };
    
  # ── 光标 ──────────────────────────────────────────
  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
    gtk.enable = true;
  };

  # ── XDG / MIME ────────────────────────────────────
  xdg.enable = true;
  xdg.mime.enable = true;
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/plain" = "org.xfce.mousepad.desktop";
      "text/markdown" = "org.xfce.mousepad.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "inode/directory" = "dev.noctalia.luciole.desktop";
      "video/mp4" = "mpv.desktop";
      "video/x-matroska" = "mpv.desktop";          
      "application/x-matroska" = "mpv.desktop";    
      "video/webm" = "mpv.desktop";
      "video/x-msvideo" = "mpv.desktop";           
      "video/mpeg" = "mpv.desktop";
      "video/quicktime" = "mpv.desktop";           
      "video/x-flv" = "mpv.desktop";               
      "video/ogg" = "mpv.desktop";
      "video/3gpp" = "mpv.desktop";
      "video/x-ms-wmv" = "mpv.desktop";
      "application/zip" = "xarchiver.desktop";
      "application/x-zip-compressed" = "xarchiver.desktop";
      "application/x-rar" = "xarchiver.desktop";
      "application/x-rar-compressed" = "xarchiver.desktop";
      "application/x-7z-compressed" = "xarchiver.desktop";
      "application/x-tar" = "xarchiver.desktop";
      "application/gzip" = "xarchiver.desktop";
      "application/x-bzip2" = "xarchiver.desktop";
      "application/x-xz" = "xarchiver.desktop";
    };
  };

  # ── 字体别名 ──────────────────────────────────────
  fonts.fontconfig.defaultFonts = {
    serif = [ "Noto Serif CJK SC" ];
    sansSerif = [ "Noto Sans CJK SC" ];
    monospace = [ "JetBrainsMono Nerd Font" ];
    emoji = [ "Noto Color Emoji" ];
  };

  # ── 外设 ──────────────────────────────────────────
  services.udiskie = {
    enable = true;
    automount = true;
  };

  # ── Shell / Git ───────────────────────────────────
  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "uwuhz";
      email = "350775536@qq.com";
    };
  };

  # ── 提示符：Starship ──────────────────────────────
  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    settings = {
      add_newline = false;
      format = builtins.concatStringsSep "" [
        "[](bg:#F5A9B8)"
        "$username"
        "[](fg:#F5A9B8 bg:#F7C59F)"
        "$directory"
        "[](fg:#F7C59F bg:#F6D68D)"
        "$git_branch"
        "$git_status"
        "[](fg:#F6D68D bg:#A8DADC)"
        "$time"
        "[](fg:#A8DADC)"
        "$line_break"
        "$character"
      ];

      username = {
        show_always = true;
        style_user = "fg:#493B45 bg:#F5A9B8";
        style_root = "fg:#493B45 bg:#F5A9B8";
        format = "[  $user ]($style)";
        disabled = false;
      };

      directory = {
        style = "fg:#493B45 bg:#F7C59F";
        format = "[ $path ]($style)";
        truncation_length = 3;
        truncation_symbol = "…/";
        read_only = " ";
      };

      git_branch = {
        symbol = "  ";
        style = "fg:#493B45 bg:#F6D68D";
        format = "[$symbol$branch ]($style)";
      };

      git_status = {
        style = "fg:#493B45 bg:#F6D68D";
        format = "[$all_status$ahead_behind ]($style)";
      };

      time = {
        disabled = false;
        time_format = "%H:%M";
        style = "fg:#35445B bg:#A8DADC";
        format = "[  $time ]($style)";
      };

      character = {
        success_symbol = "[❯](bold #A8DADC)";
        error_symbol = "[❯](bold #F38BA8)";
        vimcmd_symbol = "[❮](bold #A8DADC)";
      };
    };
  };

  # ── 桌面组件：Niri / Noctalia / Luciole / Kitty ───
  xdg.configFile."niri/config.kdl".source = pkgs.runCommand "niri-config-checked" {
    nativeBuildInputs = [ pkgs.niri ];
  } ''
    niri validate --config ${./niri/config.kdl}
    cp ${./niri/config.kdl} $out
  '';
  
  programs.noctalia = {
    enable = true;
    settings = ./noctalia/config.toml;
    systemd.enable = false;
  };

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "list";
        show_hidden = false;
      };
    };
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 13.5;
    };
    settings = {
      background_opacity = "0.75";
      dynamic_background_opacity = true;
    };
  };

  # ── 系统信息：Fastfetch ───────────────────────────
  xdg.configFile."fastfetch/logo.png".source = ./fastfetch/logo/nixos-girl.png;

  programs.fastfetch = {
    enable = true;
    settings = builtins.fromJSON (builtins.readFile ./fastfetch/config.json);
  };

  # ── 浏览器：Firefox ──────────────────────────────
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;
      path = "default";
      extraConfig = ''
        user_pref("browser.newtabpage.activity-stream.improvesearch.handoffToAwesomebar", false);
        user_pref("extensions.getAddons.showPane", false);
        user_pref("extensions.htmlaboutaddons.recommendations.enabled", false);
        user_pref("media.ffmpeg.vaapi.enabled", true);
        user_pref("media.hardware-video-decoding.force-enabled", true);
      '';
    };
  };

  # ── 应用启用 ──────────────────────────────────────
  programs.obs-studio.enable = true;

  programs.thunderbird = {
    enable = true;
    profiles.default = {
      isDefault = true;
      withExternalGnupg = true;
    };
  };

  programs.mpv = {
    enable = true;
    config = {
      hwdec = "nvdec";
      hwdec-software-fallback = false;
      sub-font = "Noto Sans CJK SC";
      sub-font-size = 42;
      sub-color = "#FFFFFF";
      sub-border-size = 2;
      sub-shadow-offset = 1;
      osd-font = "Noto Sans CJK SC";
      osd-font-size = 32;
      title = "\${media-title}";
    };
  };

  xdg.configFile."mpv/menu.conf".text = ''
    播放/暂停	cycle pause
    停止	stop

    播放列表	$playlist
    音视频轨道	$tracks
    章节	$chapters

    播放速度
      50%	set speed 0.5
      75%	set speed 0.75
      正常速度	set speed 1
      125%	set speed 1.25
      150%	set speed 1.5
      200%	set speed 2

    视频
      视频轨道	$video-tracks
      截图	screenshot
      视频比例
        16:9	set video-aspect-override 16:9
        4:3	set video-aspect-override 4:3

    音频
      音频轨道	$audio-tracks
      静音	cycle mute
      音量增加	add volume 2
      音量降低	add volume -2

    字幕
      字幕轨道	$sub-tracks
      显示/隐藏字幕	cycle sub-visibility
      字幕延迟增加	add sub-delay 0.1
      字幕延迟减少	add sub-delay -0.1

    窗口
      全屏	cycle fullscreen
      窗口边框	cycle border

    查看
      播放统计信息	script-binding stats/display-page-1-toggle
      文件信息	script-binding stats/display-page-5-toggle

    退出   quit
  '';

  # ── 包列表 ────────────────────────────────────────
  home.packages = with pkgs; [
    xwayland-satellite
    gparted
    unrar
    xarchiver
    btop
    mousepad
    qq
    wechat
    splayer-next
    telegram-desktop
    qbittorrent
    onlyoffice-desktopeditors
    inputs.deepseek-harness.packages.${pkgs.stdenv.hostPlatform.system}.dsh-desktop-official
  ];
}
