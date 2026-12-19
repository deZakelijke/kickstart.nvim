-- NOTE: I don't really use this anymore
return { -- Automatically formatted python docstrings
  'heavenshell/vim-pydocstring',
  init = function()
    vim.g.pydocstring_doq_path = '/home/micha/.local/bin/doq'
    vim.g.pydocstring_enable_mapping = 0 -- disables the default <C-l> map in Python buffers
    vim.g.pydocstring_formatter = 'numpy'
  end,
  config = function()
    vim.keymap.set('n', '<leader>pdg', '<CMD>Pydocstring<CR>', { desc = '[P]ython [D]ocstring [G]enerate' })
    vim.keymap.set('n', '<leader>pda', '<CMD>PydocstringFormat<CR>', { desc = '[P]ython [D]ocstring [A]ll in Class' })
  end,
}
-- vim: ts=2 sts=2 sw=2 et
