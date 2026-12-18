-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically

  -- "gc" to comment visual regions/lines
  { 'numToStr/Comment.nvim', opts = {} },

  require 'kickstart.plugins.which-key',

  require 'kickstart.plugins.telescope',

  require 'kickstart.plugins.telescope-undo',

  require 'kickstart.plugins.lspconfig',

  require 'kickstart.plugins.conform',

  require 'kickstart.plugins.snacks',

  require 'kickstart.plugins.cmp',

  require 'kickstart.plugins.tokyonight',
  -- require 'kickstart.plugins.oceanic-next',

  require 'kickstart.plugins.todo-comments',

  require 'kickstart.plugins.mini',

  require 'kickstart.plugins.treesitter',

  require 'kickstart.plugins.treesitter-context',

  require 'kickstart.plugins.treesitter-textobjects',

  require 'kickstart.plugins.trouble',

  require 'kickstart.plugins.harpoon',

  require 'kickstart.plugins.venv-selector',

  require 'kickstart.plugins.lazygit',

  require 'kickstart.plugins.blink',

  require 'kickstart.plugins.copilot',

  require 'kickstart.plugins.copilot_chat',

  require 'kickstart.plugins.sidekick',

  require 'kickstart.plugins.oil',

  require 'kickstart.plugins.vim-pydocstring',

  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  --    For additional information, see `:help lazy.nvim-lazy.nvim-structuring-your-plugins`
  -- { import = 'custom.plugins' },
}, {
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
  performance = {
    rtp = {
      -- lazy.nvim resets the runtimepath, which drops the distro's bundled
      -- treesitter parsers (e.g. vimdoc, needed by :helptags). Keep them.
      paths = vim.tbl_filter(function(p)
        return p:match '/lib/[^,]*/nvim$' ~= nil
      end, vim.opt.rtp:get()),
    },
  },
})

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
