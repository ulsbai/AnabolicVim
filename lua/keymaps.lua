-- Make enter not happen twice on raspberry pi, etc
vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    io.stdout:write("\27[>0u]")
  end,
})

-- Keep indentation when pressing Enter in Insert mode
vim.keymap.set("i", "<CR>", "<CR>x<BS>", {noremap=true})

-- Keep indentation when opening new lines with 'o' or 'O' in Normal mode
vim.keymap.set("n", "o", "ox<BS>", {noremap=true})
vim.keymap.set("n", "O", "Ox<BS>", {noremap=true})

-- Auto-closing braces with enter
vim.keymap.set('i', '{<CR>', '{<CR>}<ESC>O', {noremap=true})

-- Shortcuts
vim.keymap.set("n", "<leader>h", "<cmd>noh<CR>")
vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename)
vim.keymap.set({'n', 'v', 'o'}, '<leader>h', '^')
vim.keymap.set({'n', 'v', 'o'}, '<leader>l', '$')

-- Open full warning/error popup under cursor for lsp
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)

-- Jump to previous/next warning or error (also built-in as [d and ]d in Neovim 0.10+)
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)

-- Apply clang-tidy quick-fixes automatically
vim.keymap.set("n", "<leader>D", vim.lsp.buf.code_action)
