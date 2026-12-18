{
  config,
  pkgs,
  lib,
  user,
  ...
}:
let
  cfg = config.features.obsidian;
in
{
  options.features.obsidian = {
    enable = lib.mkEnableOption "obsidian";
  };

  config = lib.mkIf cfg.enable {
    home-manager.users.${user} = {
      programs.obsidian = {
        enable = true;
        vaults.notes.target = "Documents/Obsidian";
        defaultSettings.app = {
          alwaysUpdateLInks = true;
          spellcheck = true;
        };
      };
    };
  };
}
