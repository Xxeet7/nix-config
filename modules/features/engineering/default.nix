{ den, ... }:
{
  den.aspects.engineering = {
    includes = with den.aspects; [
      git
      gitu
      gh
      lazygit
      alacritty
      devenv
      dbeaver
      neovide
      nixvim
    ];
  };
}
