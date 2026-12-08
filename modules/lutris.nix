{ pkgs, ... }:

{
  # Desktop-only: needs 32-bit graphics; reuses Steam for Proton runners.
  home.packages = [ pkgs.lutris ];
}