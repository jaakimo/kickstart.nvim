-- vim.pack.add {'lewis6991/gitsigns.nvim'}
-- require('gitsigns').setup()

local function next_hunk()
  local gs = require 'gitsigns'
  gs.nav_hunk 'next'
end
local function prev_hunk()
  local gs = require 'gitsigns'
  gs.nav_hunk 'prev'
end
local function inspect_hunk()
  local gs = require 'gitsigns'
  gs.preview_hunk()
end
local function inspect_hunk_inline()
  local gs = require 'gitsigns'
  gs.preview_hunk_inline()
end

local function next_hunk_inspect()
  local gs = require 'gitsigns'
  print 'next'
  gs.nav_hunk 'next'
  vim.keymap.set('n', 'n', next_hunk, { desc = 'Jump to next git change hunk' })
  vim.keymap.set('n', 'p', prev_hunk, { desc = 'Jump to previous git change hunk' })
  vim.keymap.set('n', '<Tab>', inspect_hunk_inline, { desc = 'Inspect hunk inline' })
  vim.keymap.set('n', '<s-Tab>', inspect_hunk, { desc = 'Inspect hunk' })
  vim.keymap.set('n', '<Esc>', function()
    vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
    vim.keymap.set('n', 'n', 'n')
    vim.keymap.del('n', 'p')
    vim.keymap.del('n', '<Tab>')
  end)
end

local function prev_hunk_inspect()
  local gs = require 'gitsigns'
  print 'prev'
  gs.nav_hunk 'prev'
  gs.preview_hunk_inline()
end

vim.keymap.set('n', '<leader>gn', next_hunk_inspect)
vim.keymap.set('n', '<leader>g<S-n>', prev_hunk_inspect)
vim.keymap.set('n', '<leader>gs', '<cmd>Git status<CR>')

