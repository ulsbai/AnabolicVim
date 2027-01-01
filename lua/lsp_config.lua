require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "clangd" },
})

-- Configure clangd
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
  },
})
vim.lsp.enable("clangd")

-- Auto-format on save using your .clang-format file
vim.api.nvim_create_autocmd("LspAttach", {
  pattern = {"*.c", "*.cpp", "*.h", "*.hpp"},
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "clangd" then
      client.server_capabilities.semanticTokensProvider = nil
      
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = args.buf,
        callback = function()
          vim.lsp.buf.format({bufnr=args.buf, id=client.id})
        end,
      })
    end
  end,
})

-- AI thing to make diagnostics show up
-- High-contrast diagnostic colors for light/white backgrounds
local function set_diagnostic_highlights()
  -- 1. Inline virtual text (at the end of lines)
  vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError",       { fg = "#d20f39", bg = "#fadce3", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn",        { fg = "#df8e1d", bg = "#f9ebd2", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo",        { fg = "#1e66f5", bg = "#dce6fa", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint",        { fg = "#179299", bg = "#d9f0f1", bold = true })
  -- Unused variables/includes use 'Unnecessary' (which defaults to faint Comment gray!)
  vim.api.nvim_set_hl(0, "DiagnosticVirtualTextUnnecessary", { fg = "#8839ef", bg = "#eadcfb", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticUnnecessary",            { fg = "#4c4f69", underline = true })

  -- 2. Floating popup window (<leader>d)
  vim.api.nvim_set_hl(0, "NormalFloat",               { fg = "#4c4f69", bg = "#e6e9ef" })
  vim.api.nvim_set_hl(0, "FloatBorder",               { fg = "#7287fd", bg = "#e6e9ef" })
  vim.api.nvim_set_hl(0, "DiagnosticFloatingError",   { fg = "#d20f39", bg = "#e6e9ef", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticFloatingWarn",    { fg = "#df8e1d", bg = "#e6e9ef", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticFloatingInfo",    { fg = "#1e66f5", bg = "#e6e9ef", bold = true })
  vim.api.nvim_set_hl(0, "DiagnosticFloatingHint",    { fg = "#179299", bg = "#e6e9ef", bold = true })
end

set_diagnostic_highlights()

-- Keep these overrides even if you switch colorschemes later
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_diagnostic_highlights,
})
