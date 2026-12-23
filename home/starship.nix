{ config, pkgs, ... }:

{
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
}
