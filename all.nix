{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./common.nix
    ./python.nix
    ./rust.nix
    ./lean.nix
    ./tofu.nix
    ./latex.nix
    ./typst.nix
    ./javascript.nix
    ./svelte.nix
    ./bash.nix
    ./sql.nix
    ./ltex.nix
    ./codecompanion.nix
    ./json.nix
  ];

  config = {
    # Enable every language-specific configuration
    pythonConfig.enable = true;
    rustConfig.enable = true;
    leanConfig.enable = true;
    tofuConfig.enable = true;
    bashConfig.enable = true;
    javascriptConfig.enable = true;
    svelteConfig.enable = true;

    # Enable document formats with a default language
    latexConfig = {
      enable = true;
    };
    typstConfig = {
      enable = true;
    };
    ltexConfig = {
      enable = true;
      language = "de-DE";
      # Keep LanguageTool separate from llama-swap's default port 8081.
      languagetoolServer = "http://localhost:8082";
    };
    sqlConfig.enable = true;
    codecompanionConfig = {
      enable = true;
    };
    jsonConfig.enable = true;

    # Add extra global tools that were in your original monolithic config
    # environment.systemPackages = with pkgs; [
    #   ripgrep
    #   fd
    #   nixfmt
    #   typstyle
    # ];
  };
}
