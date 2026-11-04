# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  lib,
  oldnixpkgs,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ./../../nixos
  ];

  # Docker
  virtualisation.docker.enable = true;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = [ "ntfs" ];

  # boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "enp6s0" ];
  };

  # Enable networking
  networking.networkmanager.enable = true;
  # networking.networkmanager.insertNameservers = [ "1.1.1.1" "8.8.8.8" ];
  services.resolved.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Tallinn";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "et_EE.UTF-8";
    LC_IDENTIFICATION = "et_EE.UTF-8";
    LC_MEASUREMENT = "et_EE.UTF-8";
    LC_MONETARY = "et_EE.UTF-8";
    LC_NAME = "et_EE.UTF-8";
    LC_NUMERIC = "et_EE.UTF-8";
    LC_PAPER = "et_EE.UTF-8";
    LC_TELEPHONE = "et_EE.UTF-8";
  };

  programs.zsh.enable = true;

  security.polkit.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.stazis = {
    shell = pkgs.zsh;
    isNormalUser = true;
    description = "stazis";
    extraGroups = [
      "networkmanager"
      "wheel"
      # "docker" # DO NOT ADD
      # "input"
      # "plugdev"
    ];
    packages = with pkgs; [ ];
  };

  security.sudo.wheelNeedsPassword = true;

  # Enable automatic login for the user.
  services.getty.autologinUser = "stazis";

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    substituters = [
      "https://hyprland.cachix.org"
    ];

    trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
    ];
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  hardware.steam-hardware.enable = true;
  programs = {
    steam = {
      enable = true;
      # extest.enable = true;
      # extraPackages = with pkgs; [
      #   hidapi
      # ];
    };

    _1password-gui.enable = true;
    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };
    xfconf.enable = true;
  };
  services.gvfs.enable = true; # Mount, trash, and other functionalities
  services.gnome.glib-networking.enable = true;
  services.tumbler.enable = true; # Thumbnail support for images

  # sound.enable = true;
  # sound.mediaKeys.enable = true;
  hardware.alsa.enablePersistence = true;

  fonts.packages = with pkgs; [
    fira-code
    noto-fonts-cjk-sans
    nerd-fonts.fira-code
    nerd-fonts.roboto-mono

    corefonts
    vista-fonts
  ];
  # ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

  system.stateVersion = "24.11"; # Did you read the comment?
}
