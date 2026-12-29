{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in {
      packages.aarch64-darwin.default = pkgs.buildEnv {
        name = "my-tools";
        paths = with pkgs; [
          direnv
          nix-direnv
          nil
          nixd
          omniwm
          pay-respects
          typst
          stow
        ];
      };
    };
}
