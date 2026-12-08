{ ... }:

{
  virtualisation.docker.enable = true;

  # docker group membership is root-equivalent.
  users.users.nixos_user.extraGroups = [ "docker" ];
}