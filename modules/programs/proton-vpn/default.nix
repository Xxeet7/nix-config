{
  den.aspects.proton-vpn = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          proton-vpn
        ];
      };
  };
}
