{ inputs, ... }:
{
  flake-file.inputs = {
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.aspects.stylix = {
    nixos =
      { pkgs, ... }:
      {
        imports = [
          (inputs.stylix.nixosModules.stylix or { })
        ];
        stylix = {
          enable = true;
          base16Scheme = "${pkgs.base16-schemes}/share/themes/oxocarbon-dark.yaml";
          image = ./image.png;
          polarity = "dark";
          fonts = {
            monospace = {
              package = pkgs.maple-mono.NF;
              name = "Maple Mono NF";
            };

            serif = {
              package = pkgs.dejavu_fonts;
              name = "DejaVu Serif";
            };

            sansSerif = {
              package = pkgs.dejavu_fonts;
              name = "DejaVu Sans";
            };

            emoji = {
              package = pkgs.noto-fonts-color-emoji;
              name = "Noto Color Emoji";
            };
          };
          cursor = {
            package = pkgs.phinger-cursors;
            name = "phinger-cursors-dark";
            size = 32;
          };
          icons = {
            enable = true;
            package = pkgs.papirus-icon-theme;
            dark = "Papirus-Dark";
            light = "Papirus-Light";
          };
        };
      };
  };
}
