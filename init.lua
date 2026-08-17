vim.g.mapleader = " "
vim.opt.textwidth = 80

require("lazy.config")
require("treesitter.config")
require("oil-lua.config")
require("lua-line.config")
require("vague-theme.config")
require("lsp.rust_analyzer")
require("lsp.gopls")
require("lsp.jdtls")
require("bindings")

--vim related
--vim.opt.shortmess:append('I')
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.wo.relativenumber = true
vim.wo.number = true
vim.opt.undofile = true
vim.diagnostic.config({
    update_in_insert = false, -- keep off, but rely on save
    virtual_text = true,
    signs = true,
    underline = true,
    severity_sort = true,
})

--vim.lsp.config('*', {
--  capabilities = require('blink.cmp').get_lsp_capabilities(),
--})

--auto cammand dart format on save;
vim.api.nvim_create_autocmd('BufWritePre', {
    pattern = '*',
    callback = function()
        vim.lsp.buf.format({ async = true })
    end,
})

--Color scheme
--vim.cmd("colorscheme slate")
--
--Treesitter related.
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})
