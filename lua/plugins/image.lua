-- Noctty settings for the current font and zoom.
local cell_width, cell_height = 16, 37
local default_width = 500 -- maximum pixels for unmarked images
local obsidian_scale = 125 -- estimated percentage for explicit widths

return {
  '3rd/image.nvim',
  lazy = false,
  build = false,

  config = function()
    -- Force direct image transmission under WSL.
    -- Restore the original environment immediately afterward.
    if vim.env.WSL_DISTRO_NAME then
      local old = vim.env.SSH_TTY
      vim.env.SSH_TTY = '/dev/tty'

      local ok, err = pcall(require, 'image/backends/kitty')

      vim.env.SSH_TTY = old

      if not ok then
        error(err)
      end

      -- ConPTY may omit the pixel dimensions, leaving image.nvim's 8x16
      -- estimate. Only replace that estimate, using the tested Noctty font.
      local term = require 'image/utils/term'
      local function calibrate()
        local s = term.get_size()
        if not s or s.cell_width ~= 8 or s.cell_height ~= 16 then
          return
        end
        s.cell_width, s.cell_height = cell_width, cell_height
        s.screen_x = s.screen_cols * s.cell_width
        s.screen_y = s.screen_rows * s.cell_height
      end
      calibrate()
      vim.api.nvim_create_autocmd('VimResized', {
        group = vim.api.nvim_create_augroup('NocttyImageSize', { clear = true }),
        callback = calibrate,
      })
    end

    -- Approximate display pixels per Obsidian CSS pixel at the current zoom.
    -- This is independent of the cell dimensions used for virtual padding.
    local width_percent = vim.env.WSL_DISTRO_NAME and obsidian_scale or 100

    local function requested_width(image)
      local g = image.geometry
      local line = vim.api.nvim_buf_get_lines(image.buffer, g.y, g.y + 1, false)[1] or ''
      if image.namespace == 'markdown' then
        local label = line:sub(g.x + 1):match '^!%[(.-)%]%('
        return label and tonumber(label:match '|(%d+)$')
      end

      -- The HTML integration anchors the image on the src attribute.
      for start, tag, finish in line:gmatch '()(<[iI][mM][gG]%s[^>]*>)()' do
        if start <= g.x + 1 and g.x + 1 < finish then
          return tonumber((tag:lower():match [=[%swidth%s*=%s*["']?(%d+)%s*["'%s/>]]=]))
        end
      end
    end

    -- image.nvim has no per-link width option. Supply the geometry before
    -- its own renderer computes aspect ratio, clipping and virtual lines.
    local renderer = require 'image/renderer'
    local term = require 'image/utils/term'
    local render = renderer.render
    renderer.render = function(image)
      if image.with_virtual_padding and (image.namespace == 'markdown' or image.namespace == 'html') and vim.api.nvim_buf_is_loaded(image.buffer) then
        local size = term.get_size()
        if size and size.cell_width > 0 then
          local px = requested_width(image)
          if px and px >= 1 then
            px = px * width_percent / 100
          else
            px = math.min(default_width, image.image_width)
          end
          image.geometry.width = math.max(1, math.floor(px / size.cell_width + 0.5))
          image.geometry.height = nil
        end
      end
      return render(image)
    end

    local function resolve_path(document, image, resolve)
      return resolve(document, vim.uri_decode(image))
    end

    require('image').setup {
      backend = 'kitty',
      kitty_method = 'normal',
      processor = 'magick_cli',

      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = false,
          only_render_image_at_cursor = false,
          filetypes = { 'markdown' },
          resolve_image_path = resolve_path,
        },

        html = {
          enabled = true,
          clear_in_insert_mode = false,
          download_remote_images = false,
          only_render_image_at_cursor = false,
          filetypes = { 'markdown', 'html' },
          resolve_image_path = resolve_path,
        },

        neorg = { enabled = false },
        typst = { enabled = false },
        css = { enabled = false },
      },

      max_width = nil,
      max_height = nil,

      max_width_window_percentage = 100,
      max_height_window_percentage = 50,

      scale_factor = 1.0,

      window_overlap_clear_enabled = false,

      editor_only_render_when_focused = false,
    }

    vim.api.nvim_create_user_command('ImageScale', function(opts)
      if opts.args == '' then
        print(('Explicit image widths: %g%%'):format(width_percent))
        return
      end
      local value = tonumber(opts.args)
      if not value or value < 10 or value > 400 then
        error 'Use :ImageScale 125 or another percentage from 10 to 400'
      end
      width_percent = value
      for _, img in ipairs(require('image').get_images()) do
        if img.is_rendered and img.with_virtual_padding and (img.namespace == 'markdown' or img.namespace == 'html') then
          img:render()
        end
      end
    end, { nargs = '?', desc = 'Set explicit image width scale for this session' })
  end,
}
