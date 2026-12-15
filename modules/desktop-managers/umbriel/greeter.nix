{
  den.aspects.noctalia-greeter = {
    nixos = _: {
      services = {
        displayManager = {
          noctalia-greeter = {
            enable = true;
          };
          defaultSession = "umbriel";
        };
      };
    };
  };
}
