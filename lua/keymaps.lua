-- Keep indentation when pressing Enter in Insert mode
vim.keymap.set("i", "<CR>", "<CR>x<BS>", { noremap = true })

-- Keep indentation when opening new lines with 'o' or 'O' in Normal mode
vim.keymap.set("n", "o", "ox<BS>", { noremap = true })
vim.keymap.set("n", "O", "Ox<BS>", { noremap = true })
