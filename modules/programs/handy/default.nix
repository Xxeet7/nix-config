{
  den.aspects.handy = {
    homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        handy
      ];
    };
  };
}
