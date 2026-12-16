{
  den.aspects.devenv = {
    homeManager = {
      programs = {
        devenv = {
          enable = true;
        };
        direnv = {
          enable = true;
          nix-direnv.enable = true;
        };
      };
    };
  };
}
