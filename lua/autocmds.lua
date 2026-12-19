vim.api.nvim_create_autocmd("FileType", {
  pattern = {"*.jinja", "jinja"},
  callback = function()
    vim.treesitter.start()
  end,
})

-- AI thing to make treesitter think .j2 is .jinja
vim.filetype.add({
  pattern = {
    [".*%.j2"] = function(path, bufnr)
      local inner = vim.filetype.match({ filename = path:gsub("%.j2$", ""), buf = bufnr })
      return inner and (inner .. ".jinja") or "jinja"
    end,
  },
})
