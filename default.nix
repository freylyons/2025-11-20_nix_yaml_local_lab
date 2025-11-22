let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in 
{
  compose = pkgs.writeText "compose.txt" (builtins.toJSON (import ./compose.ni));
}
