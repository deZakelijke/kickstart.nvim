return { -- Render markdown nicely inside the buffer
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown' },
  dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    latex = { enabled = false }, -- no latex parser / utftex / pylatexenc installed
  },
}
-- vim: ts=2 sts=2 sw=2 et
