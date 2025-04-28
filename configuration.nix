{ config, lib, pkgs, ... }:

let
  name = "github-actions-runner-1";
in {
  imports =
    [
      ./hardware-configuration.nix
      ./disko-config.nix
      ./github-runners.nix
      ./podman.nix
    ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;

  networking = {
    hostName = name;
    domain = "";
    useDHCP = false;
  };

  boot.loader.grub.enable = true;

  users = {
    users = {
      root = {
        openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINlapwwXZyp/qTm1y9CA5WLVL33TAAznj5FkZW4/Ftvu" # munksgaard@church
        ];
      };
    };

    mutableUsers = false;
  };

  environment.systemPackages =
    [ pkgs.tmux pkgs.git pkgs.inotify-tools pkgs.vim ];

  services.openssh = {
    enable = true;
    openFirewall = false;
  };

  services.cloud-init = {
    enable = true;
    network.enable = true;
  };

  services.tailscale = {
    enable = true;
    extraUpFlags = [ "--ssh" ];
  };

  system.stateVersion = "24.11";

  nix.gc = {
    automatic = true;
    randomizedDelaySec = "14m";
    options = "--delete-older-than 30d";
  };
}
