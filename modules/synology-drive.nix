{ pkgs, ... }:

{
  # Unfree binary.
  home.packages = [ pkgs.synology-drive-client ];
}