local M = {}
local path = vim.fn.stdpath('state') .. '/chosen-theme.txt'

function M.save(name)
  local contrast = ''
  if name == 'gruvbox' then
    contrast = require('gruvbox').config.contrast
  elseif name == 'gruvbox-material' then
    contrast = vim.g.gruvbox_material_background
  end
  vim.fn.mkdir(vim.fn.stdpath('state'), 'p')
  vim.fn.writefile({ name, vim.o.background, contrast }, path)
end

function M.restore(fallback)
  if vim.fn.filereadable(path) == 1 then
    local previous = vim.o.background
    local ok = pcall(function()
      local saved = vim.fn.readfile(path)
      local name, background, contrast = saved[1], saved[2], saved[3]
      assert(name:match('^[%w_.%-]+$'))
      if name == 'gruvbox' then
        require('gruvbox').setup { contrast = contrast or '' }
      elseif name == 'gruvbox-material' then
        vim.g.gruvbox_material_background = contrast or 'medium'
      end
      vim.o.background = background
      vim.cmd.colorscheme(name)
    end)
    if ok then return end
    vim.o.background = previous
  end
  vim.cmd.colorscheme(fallback)
end

function M.pick()
  local actions = require 'telescope.actions'
  local state = require 'telescope.actions.state'
  require('telescope.builtin').colorscheme {
    enable_preview = true,
    ignore_builtins = true,
    attach_mappings = function(buf, map)
      local function accept()
        local entry = state.get_selected_entry()
        if not entry then return end
        local name = entry.value
        actions.select_default(buf)
        M.save(name)
      end
      map('i', '<CR>', accept)
      map('n', '<CR>', accept)
      return true
    end,
  }
end

return M
