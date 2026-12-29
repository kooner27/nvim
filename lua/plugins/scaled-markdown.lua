return {
  'etieppo/scaled_markdown.nvim',
  ft = 'markdown',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  opts = {
    renderer = 'graphics',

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
}
