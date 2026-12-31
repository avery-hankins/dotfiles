{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in {
      packages.aarch64-darwin.default = pkgs.buildEnv {
        name = "my-tools";
        paths = with pkgs; [
          # nix-y stuff
          direnv
          nix-direnv
          nil
          nixd

          # terminal navigation tools
          zoxide
          bat
          eza
          fd
          ripgrep
          fzf
          tlrc
          pay-respects
          yazi

          # general dev
          neovim
          helix
          fish
          git
          jujutsu
          gh
          delta

          # media utils
          imagemagick
          ghostscript   # lets magick read pdfs
          poppler-utils # pdf utils
          ffmpeg
          yt-dlp

          # other
          omniwm
          typst
          tinymist
          stow
          uv
          jq
          fastfetch
          wget
          starship
        ];
      };
    };
}
