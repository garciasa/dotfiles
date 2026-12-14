---@diagnostic disable: undefined-global
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.cmd("highlight CursorLineNr guifg=#ff0000 guibg=NONE gui=bold")


vim.keymap.set("i", "jk", "<Esc>", {})
vim.keymap.set("n", "<leader>s", ":w<CR>", {})

-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<TAB>', ':bnext<CR>')
vim.keymap.set('n', '<s-TAB>', ':bprev<CR>')
vim.keymap.set('n', '<leader>bc', ':bw<CR>')

-- Shift line  up or down
vim.keymap.set("v", "<s-k>", ":m-2<CR>gv=gv")
vim.keymap.set("v", "<s-j>", ":m '>+1<CR>gv=gv")

vim.keymap.set("n", "<s-k>", "5k", {noremap = true})
vim.keymap.set("n", "<s-j>", "5j", {noremap = true})

if vim.fn.has("linux") == 1 then
  require("config.remote_clipboard").setup()
end
vim.opt.clipboard:append("unnamedplus")

-- Toggle Terminal 
vim.g.floaterm_height=0.8
vim.g.floaterm_width=0.8
vim.keymap.set('n', '<leader>t', ':FloatermToggle --height=0.8 --width=0.8<CR>')
vim.keymap.set('t', '<leader>t', '<C-\\><C-n>:FloatermToggle<CR>')

-- Diagnostics
local function show_float(_, bufnr)
  vim.diagnostic.open_float({ bufnr = bufnr, scope = 'cursor', focus = false })
end
vim.diagnostic.config({
  --virtual_text = true,
  --virtual_lines = true
  severity_sort = true,
  update_in_insert = false,
  float = { source = true },
  jump = { on_jump = show_float },

})

vim.keymap.set("n", "<Leader>d", vim.diagnostic.open_float, { desc = "Show diagnostics"})
