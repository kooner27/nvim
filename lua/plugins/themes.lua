-- Catppuccin picks Latte or Mocha from the current background.
local startup_theme = 'catppuccin'

local function choose_gruvbox()
  local choices = {}
  for _, scheme in ipairs { 'gruvbox', 'gruvbox-material' } do
    for _, background in ipairs { 'dark', 'light' } do
      for _, contrast in ipairs { 'soft', 'medium', 'hard' } do
        table.insert(choices, { scheme = scheme, background = background, contrast = contrast })
      end
    end
  end

  vim.ui.select(choices, {
    prompt = 'Gruvbox variant',
    format_item = function(item)
      return table.concat({ item.scheme, item.background, item.contrast }, ' / ')
    end,
  }, function(item)
    if not item then return end
    if item.scheme == 'gruvbox' then
      -- Classic Gruvbox uses an empty string for medium contrast.
      require('gruvbox').setup { contrast = item.contrast == 'medium' and '' or item.contrast }
    else
      vim.g.gruvbox_material_background = item.contrast
    end
    vim.o.background = item.background
    vim.cmd.colorscheme(item.scheme)
    require('theme_state').save(item.scheme)
  end)
end

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = false,
    priority = 1000,
    config = function()
      require('theme_state').restore(startup_theme)
    end,
  },
  {
    'ellisonleao/gruvbox.nvim',
    lazy = false,
    priority = 1010,
    opts = { contrast = 'soft' },
    keys = {
      { '<leader>tg', choose_gruvbox, desc = 'Choose Gruvbox variant' },
    },
  },
  {
    'sainnhe/gruvbox-material',
    lazy = false,
    priority = 1010,
    init = function()
      vim.g.gruvbox_material_background = 'medium'
      vim.g.gruvbox_material_foreground = 'material'
    end,
  },
  { 'rebelot/kanagawa.nvim', lazy = true },
  { 'folke/tokyonight.nvim', lazy = true },
}
