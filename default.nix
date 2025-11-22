let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
  pkgs = import nixpkgs { config = {}; overlays = []; };
  composeData = import ./compose.nix;
  yaml = pkgs.formats.yaml {};
in
{
  compose = yaml.generate "docker-compose.yml" composeData;
}
