{
  den.aspects.voxtype = {
    homeManager = _: {
      services.voxtype = {
        enable = true;
        settings = {
          state_file = "auto";
          hotkey.enabled = false;
          osd.enabled = false;
        };
        loadModels = [ "base.en" ];
      };
    };
  };
}
