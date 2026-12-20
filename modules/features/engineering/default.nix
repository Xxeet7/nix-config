{ den, ... }:
{
  den.aspects.engineering = {
    includes = with den.aspects; [
      git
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
