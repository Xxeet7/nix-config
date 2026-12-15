{
  den.aspects.zotero = {
    homeManager = { pkgs, ... }: {
      nixpkgs.config.permittedInsecurePackages = [
        "firefox-esr-140-bin-unwrapped-140.17.0esr"
      ];
      home.packages = with pkgs; [
        zotero
      ];
    };
  };
}
