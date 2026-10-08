{ pkgs, inputs, ... }:
{
  # Configure keymap in X11
  services = {
    xserver = {
      xkb = {
        layout = "us";
        variant = "";
      };

      enable = true;
      videoDrivers = [ "amdgpu" ];
    };
    displayManager = {
      sddm = {
        enable = true;
        wayland.enable = true;
      };
      autoLogin.enable = true;
      autoLogin.user = "stazis";
    };
    upower.enable = true;
    logiops = {
      enable = true;
      # Give the Bolt receiver time to initialize the mouse after logid starts.
      config.io_timeout = 60000.0;
      config.devices = [
        {
          name = "MX Master 3S";
          buttons = [
            {
              cid = 195; # 0xc3: gesture button
              action = {
                type = "Gestures";
                gestures = [
                  {
                    direction = "Left";
                    mode = "OnInterval";
                    threshold = 10;
                    interval = 20;
                    action = {
                      type = "Keypress";
                      keys = [
                        "KEY_LEFTCTRL"
                        "KEY_LEFTALT"
                        "KEY_LEFT"
                      ];
                    };
                  }
                  {
                    direction = "Right";
                    mode = "OnInterval";
                    threshold = 10;
                    interval = 20;
                    action = {
                      type = "Keypress";
                      keys = [
                        "KEY_LEFTCTRL"
                        "KEY_LEFTALT"
                        "KEY_RIGHT"
                      ];
                    };
                  }
                ];
              };
            }
          ];
        }
      ];
    };
  };

  programs = {
    hyprland = {
      enable = true;
      package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
      xwayland.enable = true;
    };
    gamescope = {
      enable = true;
      enableWsi = true;
    };
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "true";
  environment.systemPackages = with pkgs; [
    # gamescope # gamescope -w 2560 -h 1440 -W 3440 -H 1440 -f -S fit --backend wayland --force-composition -- %command%
    # hyprpaper
    # hyprcursor
    rofi
    xdg-desktop-portal-gtk
    xdg-desktop-portal
    gtk4
    gtk3
    wine-wayland
    wineWow64Packages.stable
    winetricks
    wl-clipboard
    wlogout
    gparted
    pavucontrol

    waybar
  ];

  xdg = {
    portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal
        # pkgs.xdg-desktop-portal-hyprland
      ];
      config = {
        # Add for your WM, e.g., hyprland
        common.default = [
          "hyprland"
          "gtk"
        ];
        hyprland.default = [
          "hyprland"
          "gtk"
        ];
        # "org.freedesktop.impl.portal.FileChooser" = [ "hyprland" ];
      };
    };
  };

  # programs.appimage.enable = true;
  # programs.appimage.binfmt = true;
  # programs.appimage.package = pkgs.appimage-run.override {
  #   extraPkgs = pkgs: [
  #     pkgs.icu
  #     pkgs.libxcrypt-legacy
  #     pkgs.python312
  #     pkgs.python312Packages.torch
  #   ];
  # };

}
