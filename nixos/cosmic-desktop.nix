{ config, pkgs, ... }:
{
	# ─── Cosmic ─────────────────────────────────────────────
	services.displayManager.cosmic-greeter.enable = true;
	services.desktopManager.cosmic.enable = true;  

	environment.cosmic.excludePackages = with pkgs; [
	  cosmic-player
	  cosmic-term
	];

	programs.thunar.enable = true;
	programs.thunar.plugins = with pkgs; [
	  thunar-archive-plugin 
	  thunar-volman
	]; 

    environment.systemPackages = [
 	(pkgs.catppuccin-gtk.override {
 				accents = ["blue"];
 				size = "standard";
 				tweaks = ["normal"];
 				variant = "mocha";
 	 })
 	 pkgs.alacritty
     pkgs.catppuccin-papirus-folders
     pkgs.file-roller
     pkgs.galculator
     pkgs.tumbler
    ];

    fonts.packages = with pkgs; [
 	pkgs.nerd-fonts.ubuntu
 	pkgs.nerd-fonts.ubuntu-mono
 	pkgs.noto-fonts
    pkgs.noto-fonts-color-emoji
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
