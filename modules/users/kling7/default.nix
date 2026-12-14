{ den, ... }:
let
  userName = "kling7";
in
{
  # user aspect
  den.aspects.${userName} = {
    includes = with den.aspects; [
      den.batteries.define-user
      den.batteries.primary-user
      (den.batteries.user-shell "fish")

      # DE/WM + addons
      xfce
      radiotray
      stylix

      # services
      geoclue
      redshift
      syncthing
      automatic-timezoned
      keyd
      flatpak

      # features
      browser
      chat
      engineering
      games
      office
      secretStore
      shell
      media
      ai-dev

      # addons or softwares
      fcitx5
      localsend
      obs
      obsidian
      shortwave
      proton-vpn
      handy
    ];

    user = {
      createHome = true;
      initialPassword = "test"; # change this after login
      isNormalUser = true;
    };

    nixos = _: {
      services.flatpak.packages = [
        "org.vinegarhq.Sober"
        "tech.dongdongbh.mindwtr"
        "com.bilingify.readest"
        "net.ankiweb.Anki"
      ];
    };

    homeManager =
      { pkgs, config, ... }:
      {
        home.packages = with pkgs; [
          android-tools
          wakatime-cli
        ];

        home.file."Storage".source = config.lib.file.mkOutOfStoreSymlink "/mnt/Storage";

        programs = {
          chromium = {
            extensions = [
              { id = "ponfpcnoihfmfllpaingbgckeeldkhle"; } # Enchancer for youtube
              { id = "fmiaojphifnoicpdhhcniiekcpfbkidj"; } # Monochrome mode
              { id = "dladanhaondcgpahgiflodhckhoeohoe"; } # Intention
              { id = "fccbnilmkfoeamilfnaannjjocnnigio"; } # With Intention
              { id = "nfghbmabdoakhobmimnjkamfdnpfammn"; } # Focused youtube
              { id = "mndghaafpgiinfecbbbcppppiblmjepk"; } # Free game claimer
              { id = "ocmmbfdhomnkljmjkmafegefcgcfkefo"; } # MS Reward automizer
            ];
          };
        };
      };

    # user can provide NixOS configurations
    # to any host it is included on
    # provides.to-hosts.nixos = { pkgs, ... }: { };
  };
}
