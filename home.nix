{ config, pkgs, ... }:

{
  imports = [
    ./home/niri.nix
    ./home/noctalia.nix
    ./home/kitty.nix
    ./home/starship.nix
    ./home/firefox.nix
    ./home/fastfetch.nix
    ./home/packages.nix
  ];

  # 用户基础信息
  
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.11";

  # 光标 / XDG / Git / Bash / 其他通用
  
  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
    gtk.enable = true;
  };

  xdg.enable = true;
  xdg.mime.enable = true;
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/plain" = "org.xfce.mousepad.desktop";
      "text/markdown" = "org.xfce.mousepad.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "uwuhz";
      email = "350775536@qq.com";
    };
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  programs.obs-studio.enable = true;

  programs.thunderbird = {
    enable = true;
    profiles.default = {
      isDefault = true;
      withExternalGnupg = true;
    };
  };

  programs.cava.enable = true;

  # 用户级字体别名
  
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
  # 外部设备自动挂载
  # ==========================================

  services.udiskie = {
    enable = true;
    automount = true;
  };
}
