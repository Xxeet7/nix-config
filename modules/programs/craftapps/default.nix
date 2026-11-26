_: {
  den.aspects.craftapps = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          # photocraft
          # vectorcraft
          # filmcraft
          # lightcraft
          pdfcraft

          # WARN not yet in nixpkgs
          # effectcraft
          # anicraft
          # designcraft
          # figcraft
          # texturecraft
          # materialcraft

          # soundcraft
          wordcraft
          deckcraft
          # cadcraft
          gridcraft
        ];
      };
  };
}
