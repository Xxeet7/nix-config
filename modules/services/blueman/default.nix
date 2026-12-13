{
  den.aspects.blueman = {
    nixos = _: {
      services = {
        blueman = {
          enable = true;
        };
      };
    };
  };
}
