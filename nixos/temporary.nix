{ pkgs, inputs, ... }:
{
  # nix.settings.substituters = [ "https://nixos-cache-proxy.cofob.dev" ];
  # nixpkgs.overlays = [
  #   (_: prev: {
  #     openldap = prev.openldap.overrideAttrs {
  #       doCheck = !prev.stdenv.hostPlatform.isi686;
  #     };
  #   })
  # ];
}
