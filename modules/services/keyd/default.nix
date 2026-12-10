{
  den.aspects.keyd = {
    nixos = _: {
      services.keyd = {
        enable = true;
        keyboards.default = {
          ids = [ "*" ];
          settings.main = {
            rightcontrol = "leftcontrol";
            capslock = "esc";
          };
        };
      };
    };
  };
}
