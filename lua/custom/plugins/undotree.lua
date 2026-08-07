vim.keymap.set('n', '<leader>U', '<Cmd>UndotreeToggle<CR>', {
  replace_keycodes = false,
  desc = 'UndoTree'
})
vim.pack.add { GH 'mbbill/undotree' }
