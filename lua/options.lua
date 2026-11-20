-- Indentation
vim.opt.expandtab = true
vim.g.python_recommended_style = 0
vim.g.rust_recommended_style = 0

function set_indentation(indentation_width)
  vim.opt.tabstop = indentation_width
  vim.opt.softtabstop = indentation_width
  vim.opt.shiftwidth = indentation_width
end

set_indentation(4)  -- default
vim.api.nvim_create_user_command('Indent', function(opts) set_indentation(tonumber(opts.fargs[1])) end, {nargs=1})


-- Other options
vim.opt.mouse = 'a'
vim.opt.number = true

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.showbreak = '\u{21AA} '

vim.o.autocomplete = true
vim.o.autocompletedelay = 200
vim.o.complete = '.,w,b,o'
vim.o.completeopt = 'menuone,noselect'

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.termguicolors = true
require("bufferline").setup()

vim.cmd.colorscheme("catppuccin")
vim.cmd.highlight('Normal guibg="F6F6F6"')
--vim.api.nvim_set_hl(0, 'Normal', { bg = '#F6F6F6' }) -- Fixed highlight syntax


-- Set background to light or dark depending on foot mode
local cmd = string.format("cmp -s %s %s", vim.fn.shellescape('/home/pi/.config/foot/foot.ini.light'), vim.fn.shellescape('/home/pi/.config/foot/foot.ini'))
vim.fn.system(cmd)
if vim.v.shell_error == 0 then
  vim.opt.background = 'light'
else vim.opt.background='dark' end

vim.opt.background = 'light' -- just for this computer
