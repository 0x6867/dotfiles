{ pkgs, ... }:

{
  home.packages = with pkgs; [
    gimp     # raster image editor
    rapidraw # RAW photo editor
  ];
}