return {
  'folke/snacks.nvim',
  priority = 1000,

  opts = {
    image = {
      enabled = true,
      doc = {
        enabled = true,
        inline = false,
        float = true,
      },
    },
  },
}
-- return {
--   '3rd/image.nvim',
--   opts = {
--     backend = 'kitty',
--     processor = 'magick_cli',
--
--     integrations = {
--       markdown = {
--         enabled = true,
--         clear_in_insert_mode = false,
--         download_remote_images = true,
--
--         -- EXACT cursor-only popup behavior
--         only_render_image_at_cursor = true,
--         only_render_image_at_cursor_mode = 'popup',
--         filetypes = { 'markdown', 'vimwiki' },
--       },
--
--       neorg = {
--         enabled = true,
--         filetypes = { 'norg' },
--       },
--
--       typst = {
--         enabled = false,
--       },
--
--       html = {
--         enabled = true,
--         filetypes = { 'markdown', 'html' },
--       },
--
--       css = {
--         enabled = false,
--       },
--     },
--
--     -- no size limits
--     max_width = nil,
--     max_height = nil,
--     max_width_window_percentage = nil,
--     max_height_window_percentage = nil,
--
--     scale_factor = 1.0,
--     window_overlap_clear_enabled = false,
--     window_overlap_clear_ft_ignore = {
--       'cmp_menu',
--       'cmp_docs',
--       'snacks_notif',
--       'scrollview',
--       'scrollview_sign',
--     },
--
--     editor_only_render_when_focused = false,
--     tmux_show_only_in_active_window = true,
--
--     hijack_file_patterns = {
--       '*.png',
--       '*.jpg',
--       '*.jpeg',
--       '*.gif',
--       '*.webp',
--       '*.avif',
--     },
--   },
-- }
