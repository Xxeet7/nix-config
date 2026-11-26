{
  den.aspects.audio = {
    nixos = _: {
      security.rtkit.enable = true;
      services = {
        pipewire = {
          enable = true;
          pulse.enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          # WARN Deprecated, use wp-jack instead
          # jack.enable = true;
          wireplumber.enable = true;
        };
      };
    };
  };
}
