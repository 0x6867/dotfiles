{ pkgs, ... }:

{
  # Unfree binary; mounts over FUSE.
  home.packages = [ pkgs.pcloud ];
}