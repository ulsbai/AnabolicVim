-- Make enter not happen twice on raspberry pi, etc
vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    io.stdout:write("\27[>0u]")
  end,
})

-- Keep indentation when pressing Enter in Insert mode
vim.keymap.set("i", "<CR>", "<CR>x<BS>", { noremap=true })

-- Keep indentation when opening new lines with 'o' or 'O' in Normal mode
vim.keymap.set("n", "o", "ox<BS>", { noremap=true })
vim.keymap.set("n", "O", "Ox<BS>", { noremap=true })

-- Auto-closing braces
vim.keymap.set('i', '{', '{}<Left>', {noremap=true})
vim.keymap.set('i', '{<CR>', '{<CR>}<ESC>O', {noremap=true})

-- Shortcuts
vim.keymap.set("n", "<leader>h", "<cmd>noh<CR>")
vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename)
vim.keymap.set({'n', 'v', 'o'}, '<leader>h', '^')
vim.keymap.set({'n', 'v', 'o'}, '<leader>l', '$')
