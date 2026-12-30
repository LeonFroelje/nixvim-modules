{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.typstConfig;
in
{
  options.typstConfig = with lib; {
    enable = mkEnableOption "typst config";
  };
  config = lib.mkIf cfg.enable {
    plugins = {
      typst-preview = {
        enable = true;
        settings = {
          dependencies_bin = {
            tinymist = lib.getExe pkgs.tinymist;
          };
        };
      };

      treesitter = {
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          typst
        ];
      };
      lsp = {
        servers = {
          tinymist = {
            enable = true;
            package = pkgs.tinymist;
          };
        };
      };
      conform-nvim.settings.formatters_by_ft.typst = [ "typstyle" ];
    };
  };
}
