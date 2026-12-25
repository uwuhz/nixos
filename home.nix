{ config, pkgs, ... }:

{
  # ── 用户基础信息 ──────────────────────────────────
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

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
      "video/mp4" = "vlc.desktop";
      "video/x-matroska" = "vlc.desktop";
      "video/webm" = "vlc.desktop";
      "video/mpeg" = "vlc.desktop";
      "video/quicktime" = "vlc.desktop";
      "video/x-msvideo" = "vlc.desktop";
      "video/x-flv" = "vlc.desktop";
      "video/ogg" = "vlc.desktop";
      "video/3gpp" = "vlc.desktop";
      "video/x-ms-wmv" = "vlc.desktop";
    };
  };

  # ── 字体别名 ──────────────────────────────────────
  fonts.fontconfig.defaultFonts = {
    serif = [ "Noto Serif CJK SC" ];
    sansSerif = [ "Noto Sans CJK SC" "JetBrainsMono Nerd Font" ];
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
  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

  programs.noctalia = {
    enable = true;
    settings = ./noctalia/config.toml;
    systemd.enable = true;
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

  # ── 包列表 ────────────────────────────────────────
  home.packages = with pkgs; [
    btop
    mousepad
    qq
    wechat
    vlc
    splayer-next
    telegram-desktop
    qbittorrent
    onlyoffice-desktopeditors
  ];
}
