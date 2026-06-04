{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [
    k9s
    kubeseal
    fluxcd
    kubectl
    direnv

    telegram-desktop
    firefox
    chromium
    vesktop
    weylus
    # (vesktop.overrideAttrs(oldAttrs: {
    #     version = "1.5.7";
    #     # patches = [];
    #     # phases = ["postConfigure" "preBuild" "buildPhase" "postBuild" "installPhase" "postFixup"];
    #     src = fetchFromGitHub {
    #       owner = "Vencord";
    #       repo = "Vesktop";
    #       rev = "v1.5.7";
    #       hash = "sha256-2YVaDfvhmuUx2fVm9PuMPQ3Z5iu7IHJ7dgF52a1stoM=";
    #   };
    #   pnpmDeps = pnpm_10.fetchDeps {
    #     pname = "vesktop";
    #     version = "1.5.7";
    #     fetcherVersion = 2;
    #     hash = "sha256-C05rDd5bcbR18O6ACgzS0pQdWzB99ulceOBpW+4Zbqw=";
    #   };
    # }))
    lm_sensors
    lsof
    keymapp
    # obsidian
    # syncthing
    qbittorrent
    krita

    git
    fzf
    zoxide
    jq
    openssl
    nixfmt
    nautilus
    biome
    # nushell

    geeqie

    strawberry

    unzip
    brave

    spotify
    lutris
    wowup-cf
    chiaki-ng
    godot_4
    solaar

    mixxx
    spotdl
    ffmpeg
    alsa-utils

    # inputs.caelestia-shell.packages.${system}.default
    # inputs.caelestia-cli.packages.${system}.default
    #
    # clipse

    fuzzel
    cliphist
    notify-desktop

    easyeffects

  ];

  services.playerctld.enable = true;
  nixpkgs.overlays = [
    (_: prev: {
      openldap = prev.openldap.overrideAttrs {
        doCheck = !prev.stdenv.hostPlatform.isi686;
      };
    })
  ];
}
