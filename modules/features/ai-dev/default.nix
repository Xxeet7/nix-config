{ inputs, ... }:
{
  flake-file.inputs = {
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  den.aspects.ai-dev = {
    nixos = {
      nix.settings = {
        extra-substituters = [ "https://cache.numtide.com" ];
        extra-trusted-public-keys = [
          "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        ];
      };
    };
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}; [
          opencode
          maki
          rtk
          skills
          antigravity-cli
          herdr
          herdr-app
        ];

        xdg.configFile."maki/providers.toml".text = ''
          [opencode]
          enable_free_models = true
        '';
      };
  };
}
