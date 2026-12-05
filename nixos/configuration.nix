{ config, pkgs, ... }:
{
  imports = [ 
      ./gaming.nix
      ./hardware-configuration.nix
      ./pkgs.nix
      ./realtime.nix
      ./xfce-desktop.nix
  ];

  # ─── Boot ───────────────────────────────────────────────
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  # ─── Localisation ───────────────────────────────────────
  console.keyMap = "fr";
  services.xserver.xkb.layout = "fr";
  i18n.defaultLocale = "fr_FR.UTF-8";
  time.timeZone = "Europe/Paris";

  # ─── Pipewire ───────────────────────────────────────────
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ─── Réseau ─────────────────────────────────────────────
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  
  # ─── Système ────────────────────────────────────────────
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = ["nix-command" "flakes"];
  security.sudo.extraConfig = "Defaults pwfeedback";   
  system.stateVersion = "26.11";

  # ─── Utilisateur ──────────────────────────────────────── 
  users.users."bloodsplatts" = {
    isNormalUser = true;
    description = "bloodsplatts";
    extraGroups = [ "audio" "networkmanager" "wheel" "video"];
  };
}
