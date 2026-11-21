{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.dotfiles.ghostty;
in
{
  options.dotfiles.ghostty = {
    enable = lib.mkEnableOption "ghostty";
  };

  config = lib.mkIf cfg.enable {
    programs.ghostty = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        background-opacity = 0.9;
        cursor-style-blink = false;
        font-feature = "-calt";
        font-size = 10.5;
        keybind = [
          "super+shift+enter=new_window"
        ];
        shell-integration-features = "no-cursor";
        theme = "Argonaut";
        window-inherit-working-directory = true;
      };
      systemd.enable = pkgs.stdenv.hostPlatform.isLinux;
    };
  };
}
