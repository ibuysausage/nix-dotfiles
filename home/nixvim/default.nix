{pkgs, ...}: {
  programs.nixvim = {
    enable = true;
    imports = [
      ./auto_cmds.nix
    ];

    extraPackages = [
      pkgs.luaPackages.tree-sitter-cli
    ];
    extraConfigLua = ''
      vim.opt.runtimepath:append("~/.local/share/nvim/site")
      vim.api.nvim_create_autocmd("TermOpen", {
        pattern = "*",
        callback = function()
          vim.opt_local.spell = false
          vim.opt_local.number = false
          vim.opt_local.relativenumber = false
        end,
      })
    '';
  };
  imports = [
    ./settings.nix
    ./lsp.nix
    ./keymaps.nix
    ./plugins.nix
    ./telescope.nix
    ./cmp.nix
    ./theme.nix
  ];
}
