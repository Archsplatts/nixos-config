{ config, pkgs, ... }: 
{
  # ─── Mango ──────────────────────────────────────────────
  programs.mango.enable = true;

  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs; [
    thunar-archive-plugin
    thunar-volman
  ];

  programs.gdk-pixbuf.modulePackages = [pkgs.librsvg];
  programs.waybar.enable = true;

  security.pam.services.swaylock = {};
  security.soteria.enable = true;

  services.gvfs.enable = true;

  environment.systemPackages = [
    (pkgs.catppuccin-gtk.override {
      accents = ["blue"];
      size = "standard";
      tweaks = ["normal"];
      variant = "mocha";
    })
    (pkgs.catppuccin-kvantum.override {
      accent = "blue";
      variant = "mocha";
    })
    (pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      accent = "blue";
    })
    pkgs.bibata-cursors	
    pkgs.catppuccin-papirus-folders
    pkgs.cliphist
    pkgs.file-roller
    pkgs.flameshot
    pkgs.foot
    pkgs.galculator
    pkgs.grim
    pkgs.jq
    pkgs.libnotify
    pkgs.networkmanagerapplet
    pkgs.nwg-look
    pkgs.pavucontrol
    pkgs.ristretto
    pkgs.slurp
    pkgs.swaybg
    pkgs.swayidle
    pkgs.swaylock
    pkgs.tumbler
    pkgs.wev
    pkgs.wl-clipboard
    pkgs.wl-clip-persist
    pkgs.xdg-user-dirs
  ];

  fonts.packages = [
    pkgs.nerd-fonts.ubuntu
    pkgs.nerd-fonts.ubuntu-mono
    pkgs.noto-fonts
    pkgs.noto-fonts-color-emoji
  ];

  programs.dconf.enable = true;

  qt = {
    enable = true;
    platformTheme = "qt5ct";
    style = "kvantum";
  };
  
  # ─── SDDM ───────────────────────────────────────────────
  services.displayManager.sddm = {
    enable = true;
    theme = "catppuccin-mocha-blue";
    wayland.enable = true;
  };

  services.displayManager.defaultSession = "mango";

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
