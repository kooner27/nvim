return {
  'chomosuke/typst-preview.nvim',
  lazy = false, -- or: ft = 'typst'
  version = '1.*',

  opts = {
    -- Enable debug logging to:
    -- vim.fn.stdpath('data') .. '/typst-preview/log.txt'
    debug = false,

    -- Command used to open the preview URL
    -- Example:
    -- open_cmd = 'firefox %s -P typst-preview --class typst-preview'
    open_cmd = nil,

    -- Port for the preview server (0 = random)
    port = 0,

    -- Host to bind the preview server to
    -- NOTE: 0.0.0.0 is NOT supported
    host = '127.0.0.1',

    -- Color inversion behavior
    -- 'never' | 'always' | 'auto'
    -- OR:
    -- { rest = 'auto', image = 'never' }
    invert_colors = 'never',

    -- Whether preview follows the cursor position
    follow_cursor = true,

    -- Explicit paths to dependency binaries (skip plugin download)
    dependencies_bin = {
      tinymist = nil,
      websocat = nil,
    },

    -- Extra CLI arguments passed to the previewer
    -- Example:
    -- { "--input=ver=draft", "--ignore-system-fonts" }
    extra_args = nil,

    -- Determine project root
    get_root = function(path_of_main_file)
      local root = os.getenv 'TYPST_ROOT'
      if root then
        return root
      end

      local main_dir = vim.fs.dirname(vim.fn.fnamemodify(path_of_main_file, ':p'))

      local found = vim.fs.find({ 'typst.toml', '.git' }, { path = main_dir, upward = true })

      if #found > 0 then
        return vim.fs.dirname(found[1])
      end

      return main_dir
    end,

    -- Determine main Typst file
    get_main_file = function(path_of_buffer)
      return path_of_buffer
    end,
  },
}
