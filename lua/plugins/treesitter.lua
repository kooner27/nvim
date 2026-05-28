---@module 'lazy'
---@type LazySpec
return {
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    branch = 'main',

    -- [[ Configure Treesitter ]] See `:help nvim-treesitter-intro`
    config = function()
      -- Ensure parsers are installed
      local parsers = {
        'bash',
        'c',
        'cpp',
        'rust',
        'go',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'query',
        'vim',
        'vimdoc',
        'javascript',
        'typescript',
        'tsx',
        'vue',
        'xml',
        'svelte',
      }

      require('nvim-treesitter').install(parsers)

      ---@param buf integer
      ---@param language string
      local function treesitter_try_attach(buf, language)
        -- Check if parser exists and load it
        if not vim.treesitter.language.add(language) then
          return
        end

        -- Enable syntax highlighting and other Treesitter features
        vim.treesitter.start(buf, language)

        -- Enable Treesitter-based folds
        -- For more info on folds see `:help folds`
        -- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        -- vim.wo[0][0].foldmethod = 'expr'

        -- Check if Treesitter indentation is available for this language,
        -- and if so enable it. If there is no indent query, indentexpr falls
        -- back to Vim's built-in one.
        local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

        if has_indent_query then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      local available_parsers = require('nvim-treesitter').get_available()

      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          local buf = args.buf
          local filetype = args.match

          local language = vim.treesitter.language.get_lang(filetype)
          if not language then
            return
          end

          local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

          if vim.tbl_contains(installed_parsers, language) then
            -- Enable the parser if it is installed
            treesitter_try_attach(buf, language)
          elseif vim.tbl_contains(available_parsers, language) then
            -- If a parser is available in nvim-treesitter, auto-install it,
            -- then enable it after installation finishes.
            require('nvim-treesitter').install(language):await(function()
              treesitter_try_attach(buf, language)
            end)
          else
            -- Try to enable Treesitter features in case the parser exists
            -- but is not available from nvim-treesitter.
            treesitter_try_attach(buf, language)
          end
        end,
      })

      -- There are additional nvim-treesitter modules/plugins that you can use:
      --
      --    - Show your current context:
      --      https://github.com/nvim-treesitter/nvim-treesitter-context
      --    - Treesitter + textobjects:
      --      https://github.com/nvim-treesitter/nvim-treesitter-textobjects
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
