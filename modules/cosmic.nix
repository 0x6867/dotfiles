{ config, ... }:

{
  # COSMIC writes back, so GUI changes appear as repo changes.
  xdg.configFile."cosmic".source =
    config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.root}/config/cosmic";
}