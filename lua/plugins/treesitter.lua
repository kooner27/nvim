return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local nts = require("nvim-treesitter")

      nts.setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      nts.install({
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "python",
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "json",
        "markdown",
        "markdown_inline",
      })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "lua",
          "vim",
          "vimdoc",
          "bash",
          "python",
          "javascript",
          "typescript",
          "typescriptreact",
          "javascriptreact",
          "html",
          "css",
          "json",
          "markdown",
        },
        callback = function()
          -- Highlighting
          vim.treesitter.start()

          -- Indentation, experimental according to docs
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

          -- Folding
          vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo.foldmethod = "expr"
          vim.wo.foldenable = false
        end,
      })
    end,
  },
}
