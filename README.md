# Disko Quickstart:

Disko Quickstart docs: https://github.com/nix-community/disko/blob/master/docs/quickstart.md
NixOS install guide: https://github.com/nix-community/disko/blob/master/docs/quickstart.md

```
lsblk -o NAME,SIZE,MODEL,SERIAL       # for finding name of system disk

sudo -i     # for root
cd /tmp
nmtui       # to set up Wifi
ip a        # check IP address given

git clone https://github.com/0x6867/dotfiles`
cd dotfiles
git switch master
vi hosts/desktop/disk-config.nix`      #check disk name matches lsblk output

device = "/dev/disk/by-id/nvme-<MODEL>_<SERIAL> # change device to match LSBLK output

echo -n "thisisasecret" > /tmp/secret.key`         # Need to set this for LUKS pw - WRITE IT DOWN 

sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount /tmp/dotfiles/hosts/desktop/disk-config.nix

mount | grep /mnt` # check it worked

nixos-generate-config --no-filesystems --root /mnt

mv /tmp/dotfiles /mnt/etc/nixos` #copy other files from repo into /mnt/etc/nixos such flake home and config

# add "dm-snapshot" to kernelModules
nix --experimental-features "nix-command flakes" flake check #Check it's working before running nixos-install

nixos-install --flake /mnt/etc/nixos/dotfiles/#desktop-nix`
```

