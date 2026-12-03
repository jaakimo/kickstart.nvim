local function clear_undo()
  local ul = vim.o.undolevels
  vim.o.undolevels = -1
  local keys = vim.api.nvim_replace_termcodes("a <BS><Esc>", true, false, true)
  vim.cmd.normal({ keys, bang = true })
  vim.o.undolevels = ul

  if vim.bo.undofile then
    vim.fn.delete(vim.fn.undofile(vim.fn.expand("%:p")))
  end
end


vim.api.nvim_create_user_command("ClearUndo", clear_undo, {
  desc = "Clear undo history of current buffer",
})
