{ pkgs, ... }:

{
  # Unfree (Obsidian EULA). Install only — vaults and plugins are managed by
  # the app itself.
  programs.obsidian.enable = true;

  ## Example structure for setting up a vault with specific plugins and settings
  #vaults = {
  #    notes = {
  #      target = "Documents/Obsidian";
  #      settings = {
  #        # corePlugins = [ "file-explorer" "global-search" "daily-notes" ];
  #        # communityPlugins = [ ];
  #      };
  #    };
  #  };
  #};
}
