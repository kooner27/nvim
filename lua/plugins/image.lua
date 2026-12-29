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
  end,
}
