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
        user_pref("browser.newtabpage.activity-stream.improvesearch.handoffToAwesomebar", false);
        user_pref("extensions.getAddons.showPane", false);
        user_pref("extensions.htmlaboutaddons.recommendations.enabled", false);
        user_pref("media.ffmpeg.vaapi.enabled", true);
        user_pref("media.hardware-video-decoding.force-enabled", true);
      '';
    };
  };
}
