{ inputs, pkgs, ... }:
{
  imports = [ inputs.dms-plugin-registry.nixosModules.default ];
  programs.dux-shell = {
    enable = true;
    plugins = {
      mpvpaperWallpaper.enable = true;
      wallpaperCarousel.enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    mpvpaper
    waypaper
  ];
}
