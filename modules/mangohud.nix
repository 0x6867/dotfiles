{ ... }:

{
    # Desktop-only: no NixOS programs.mangohud exists, so imported from home/desktop.nix.
    programs.mangohud = {
        enable = true;
        enableSessionWide = false; # Adds MangoHud to your environment variables
            settings = {
                fps = true;
                cpu_stats = true;
                gpu_stats = true;
            };
    };
}