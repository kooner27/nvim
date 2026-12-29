local colors = {
  '#fe8019', -- H1 Orange
  '#fabd2f', -- H2 Yellow
  '#b8bb26', -- H3 Green
  '#8ec07c', -- H4 Aqua
  '#83a598', -- H5 Blue
  '#d3869b', -- H6 Purple
}

return {
  'etieppo/scaled_markdown.nvim',
  ft = 'markdown',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },

  opts = {
    renderer = 'graphics',

    -- Rendered heading colours
    mods = {
      heading = {
        style = 'accent',

        -- D2Coding Bold (English + Korean)
        graphics = {
          font = '/mnt/c/Users/prabh/AppData/Local/Microsoft/Windows/Fonts/D2CodingBold-Ver1.3.2-20180524.ttf',
          -- font = '/mnt/c/Windows/Fonts/seguiemj.ttf',
        },

        h1 = { fg = colors[1] },
        h2 = { fg = colors[2] },
        h3 = { fg = colors[3] },
        h4 = { fg = colors[4] },
        h5 = { fg = colors[5] },
        h6 = { fg = colors[6] },
      },
    },

    reveal = {
      cursor_line = true,
      visual_selection = true,
    },

    images = {
      enabled = false,
    },

    terminal = {
      graphics_protocol = 'kitty_placeholder',
      fallback_cell_width_pixels = 16,
      fallback_cell_height_pixels = 37,
    },
  },

  config = function(_, opts)
    require('scaled_markdown').setup(opts)

    -- Match Tree-sitter heading colours to rendered headings
    local function set_heading_colors()
      for level, color in ipairs(colors) do
        vim.api.nvim_set_hl(0, '@markup.heading.' .. level .. '.markdown', {
          fg = color,
          bold = true,
        })
      end
    end

    -- Apply immediately
    set_heading_colors()

    -- Reapply whenever the Neovim colourscheme changes
    vim.api.nvim_create_autocmd('ColorScheme', {
      group = vim.api.nvim_create_augroup('MarkdownHeadingColors', {
        clear = true,
      }),
      callback = set_heading_colors,
    })
  end,
}
