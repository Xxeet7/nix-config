{
  den.aspects.gitu = {
    homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        gitu
      ];
    };
  };
}
