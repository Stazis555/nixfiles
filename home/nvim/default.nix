{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  hyprlandPackage = inputs.hyprland.packages.${system}.hyprland;
in
{
  xdg.configFile = {
    "nvim/".source = ./config;
  };

  programs = {
    neovim = {
      enable = true;
      plugins = [ pkgs.vimPlugins.nvim-treesitter.withAllGrammars ];
      withPython3 = false;
      withRuby = false;
      defaultEditor = true;
      extraWrapperArgs = [
        "--set"
        "HYPRLAND_STUBS"
        "${hyprlandPackage}/share/hypr/stubs"
      ];
      extraPackages = with pkgs; [
        lua-language-server
        tree-sitter
        nodejs
        stylua
        rust-analyzer
        # cargo
        # rustc
        nixd
        typescript-language-server
      ];
    };
    ripgrep = {
      enable = true;
    };
  };

}
