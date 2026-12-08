{ config, lib, pkgs, ... }:

{
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter.enable = true;
  services.system76-scheduler.enable = true;

  environment.systemPackages = with pkgs; [
    cosmic-ext-calculator
    cosmic-store
  ];
}