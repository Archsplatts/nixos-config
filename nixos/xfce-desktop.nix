{ config, pkgs, ... }: 
{
  # ─── SDDM ─────────────────────────────────────────────── 
  services.displayManager.sddm = {
    enable = true;
    theme = "catppuccin-mocha-blue";
  };	

  # ─── XFCE ───────────────────────────────────────────────  
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  environment.xfce.excludePackages = with pkgs; [ parole ];
  services.gvfs.enable = true;
 

  environment.systemPackages = [
    (pkgs.catppuccin-gtk.override {
      accents = ["blue"];
      size = "standard";
      tweaks = ["normal"];
      variant = "mocha";
    })
    (pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      accent = "blue";
    })
    pkgs.bibata-cursors
    pkgs.catppuccin-papirus-folders
	pkgs.feh
	pkgs.file-roller
    pkgs.galculator
    pkgs.menulibre
    pkgs.networkmanagerapplet
    pkgs.picom
    pkgs.ristretto
    pkgs.spectrwm
    pkgs.xfce4-clipman-plugin
    pkgs.xfce4-whiskermenu-plugin
  ];

  fonts.packages = [
    pkgs.nerd-fonts.ubuntu
    pkgs.nerd-fonts.ubuntu-mono
    pkgs.noto-fonts
    pkgs.noto-fonts-color-emoji
  ];

  programs.dconf.enable = true;

  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs; [
    thunar-archive-plugin
    thunar-volman
  ];

  # ─── Zsh ────────────────────────────────────────────────
  programs.starship.enable = true;
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  users.defaultUserShell = pkgs.zsh;
}
