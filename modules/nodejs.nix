{ pkgs, ... }:

{
  # Node.js for @deepseek-ai/dsh, installed via npm into ~/.local.
  home.packages = [ pkgs.nodejs_22 ];
}