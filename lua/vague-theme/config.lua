require('vague').setup({
    transparent = false, -- If true, background is not set
    bold = true, -- Disable bold globally
    italic = true, -- Disable italic globally
    on_highlights = function(hl, colors) end,
    colors = {
        bg = '#000000',
        inactiveBg = '#0a0a0c',
        fg = '#d4d4d4',
        floatBorder = '#5c5c5c',
        line = '#1a1a22',
        comment = '#6a6a85',
        builtin = '#a8d0c9',
        func = '#d18f8f',
        string = '#eab98c',
        number = '#e3a866',
        property = '#c8c8da',
        constant = '#b3b3d9',
        parameter = '#c2a3c4',
        visual = '#2a2e30',
        error = '#e0708a',
        warning = '#f5c589',
        hint = '#89a3ee',
        operator = '#95a6bc',
        keyword = '#749bbc',
        type = '#a3bcc4',
        search = '#4a5d78',
        plus = '#8ab26c',
        delta = '#f5c589',
    },
})
vim.cmd("colorscheme vague")
