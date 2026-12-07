{ pkgs, config, libs, ...}:

{
  programs.steam = {
    enable = true;
    #remotePlay.openFirewall = true;
    #dedicatedServer.penFirewall = true;
    extraCompatPackages = with pkgs; [
        proton-ge-bin
    ];
  };

}
