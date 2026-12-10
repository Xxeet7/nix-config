{ den, ... }:
{
  den.aspects.engineering = {
    includes = with den.aspects; [
      git
      lazygit
      alacritty
      devenv
      dbeaver
      neovide
      nixvim
    ];
  };
}
