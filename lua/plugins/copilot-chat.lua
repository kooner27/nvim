return {
  'CopilotC-Nvim/CopilotChat.nvim',
  dependencies = {
    { 'nvim-lua/plenary.nvim' },
  },
  build = 'make tiktoken',
  config = function()
    vim.g.copilot_no_tab_map = true

    require('CopilotChat').setup {
      window = {
        layout = 'vertical',
        width = 0.4, -- 40% of screen on the right
      },
    }

    -- Toggle chat (Ctrl+Alt+i)
    vim.keymap.set({ 'n', 'v' }, '<C-M-i>', '<cmd>CopilotChatToggle<cr>', { desc = 'Toggle Copilot Chat' })

    -- Open chat focused
    vim.keymap.set('n', '<leader>co', '<cmd>CopilotChatOpen<cr>', { desc = 'Open Copilot Chat' })

    -- Reset chat
    vim.keymap.set('n', '<leader>cr', '<cmd>CopilotChatReset<cr>', { desc = 'Reset Copilot Chat' })

    -- Prompt picker (Telescope)
    vim.keymap.set('n', '<leader>cp', '<cmd>CopilotChatPrompts<cr>', { desc = 'Copilot Prompts' })

    -- Model picker
    vim.keymap.set('n', '<leader>cm', '<cmd>CopilotChatModels<cr>', { desc = 'Copilot Models' })
  end,
}
