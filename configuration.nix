{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nix"; # Define your hostname.
  networking.networkmanager.enable = true;

  time.timeZone = "America/New_York";

  services.xserver.enable = true;

  users.users.khigg = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree 
    ];
    shell = pkgs.fish;
  };

  programs.firefox.enable = true;
  programs.fish.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
    ];
  };

  environment.systemPackages = with pkgs; [

    # Bash
    bash
    bash-language-server
    shellcheck

    # C/C++
    clang
    clang-tools
    cmake
    gcc
    gdb
    gnumake
    ninja

    # Dev Utils
    binutils
    git
    neovim
    pkg-config
    vim 
    wget

    # Hyprland
    brightnessctl
    dunst
    hyprpaper
    hyprpolkitagent
    kdePackages.dolphin
    networkmanagerapplet
    waybar
    wl-clipboard
    wofi

    # Go
    delve
    go
    gopls

    # Lua
    lua
    lua-language-server
    stylua

    # Nix
    alejandra
    nixd

    # Nvim misc
    nodejs
    tree-sitter


    # OpenGL Development
    mesa
    libGL
    glfw
    glew
    glm
    mesa-demos

    # Python
    pyright
    python3
    uv

    # RAD Debugger Dependencies
    freetype
    libX11
    libXext
    libXfixes
    libXrandr
    libglvnd

    # Terminal
    fish
    fishPlugins.fzf-fish
    fzf
    ghostty
    starship

    # Vulkan Development
    vulkan-loader
    vulkan-headers
    vulkan-tools
    vulkan-validation-layers
  ];

  hardware.graphics = {
	enable = true;
	enable32Bit = true;
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = true;

  system.stateVersion = "26.11"; # Did you read the comment?
}

