require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {"clangd", "pyright", "ruff"},
})

local fmt_group = vim.api.nvim_create_augroup("FormatOnSave", {clear=true})

-- All of the lsp keymaps
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = {buffer=args.buf, silent=true}
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    end,
})

-- Clangd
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
  group = fmt_group,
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

-- Python linting
-- AI so it works for env
-- Helper to find .venv, venv, or env in the project root
local function get_python_path(workspace)
  if vim.env.VIRTUAL_ENV then
    return vim.env.VIRTUAL_ENV .. "/bin/python"
  end
  for _, folder in ipairs({ ".venv", "venv", "env" }) do
    local candidate = workspace .. "/" .. folder .. "/bin/python"
    if vim.fn.executable(candidate) == 1 then
      return candidate
    end
  end
  return vim.fn.exepath("python3") or "python"
end

vim.lsp.config("pyright", {
  before_init = function(_, config)
    config.settings = config.settings or {}
    config.settings.python = config.settings.python or {}
    config.settings.python.pythonPath = get_python_path(config.root_dir or vim.fn.getcwd())
  end,
})
vim.lsp.enable("pyright")
vim.lsp.enable("ruff")

-- Auto-format on save using yapf
vim.api.nvim_create_autocmd("BufWritePre", {
  group = fmt_group,
  pattern = "*.py",
  callback = function()
    -- Save cursor and window scroll view so formatting doesn't jump your screen
    local view = vim.fn.winsaveview()
    vim.cmd("silent %!yapf")
    -- If yapf failed (e.g., syntax error in Python file), undo the error output
    if vim.v.shell_error ~= 0 then
      vim.cmd("silent undo")
    end
    vim.fn.winrestview(view)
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
