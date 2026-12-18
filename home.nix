{ config, pkgs, username, ... }:

{
  home.username = username;
  home.homeDirectory = "/home/${username}";

  # Essentials for a usable Hyprland session
  home.packages = with pkgs; [
    kitty        # Default Hyprland terminal
    waybar       # Status bar
    rofi         # App launcher
    dunst        # Notifications
    wl-clipboard # Wayland clipboard utilities
  ];

  programs.home-manager.enable = true;

  home.stateVersion = "26.11";
}