{ config, pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;
      path = "default";
      extraConfig = ''
        user_pref("browser.newtabpage.activity-stream.improvesearch.handoffToAwesomebar", true);
        user_pref("extensions.getAddons.showPane", true);
        user_pref("extensions.htmlaboutaddons.recommendations.enabled", true);
        user_pref("media.ffmpeg.vaapi.enabled", true);
        user_pref("media.hardware-video-decoding.force-enabled", true);
      '';
    };
  };
}
