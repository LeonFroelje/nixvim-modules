{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.tofuConfig;
in
{
  options.tofuConfig.enable = lib.mkEnableOption "OpenTofu support";
  config = lib.mkIf cfg.enable {
    plugins.treesitter.grammarPackages = [ pkgs.vimPlugins.nvim-treesitter.builtGrammars.terraform ];
    plugins.lsp.servers = {
      tofu_ls = {
        enable = true;
        filetypes = [
          "opentofu"
          "opentofu-vars"
          "terraform"
          "terraform-vars"
        ];
      };
    };
    plugins.conform-nvim.settings.formatters_by_ft = {
      opentofu = [ "tofu_fmt" ];
      "opentofu-vars" = [ "tofu_fmt" ];
      terraform = [ "tofu_fmt" ];
      "terraform-vars" = [ "tofu_fmt" ];
    };
  };
}
