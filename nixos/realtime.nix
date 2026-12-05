{ config, lib, pkgs, ... }: 
{
  # ─── Dépendances Soundshed ───────────────────────────────
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      alsa-lib
      atk
      cairo
      dbus
      fontconfig
      freetype
      gdk-pixbuf
      glib
      gst_all_1.gst-plugins-base
      gst_all_1.gstreamer
      gtk3
      harfbuzz
      libGL
      libGLU
      libglvnd
      libsoup_3
      libwebp
      libx11
      libxcursor
      libxext
      libxinerama
      libxkbcommon
      libxrandr
      mesa
      pango
      vulkan-loader
      wayland
      webkitgtk_4_1
    ];
  };

  # ─── Paquets ─────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
  	helvum
  	reaper
  	tuxguitar
  	yabridge
  	yabridgectl
  ];

  # ─── Realtime ────────────────────────────────────────────
  security.rtkit.enable = true;
}
