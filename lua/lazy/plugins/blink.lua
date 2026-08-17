return {
    'saghen/blink.cmp',

    dependencies = {
        'rafamadriz/friendly-snippets',
    },

    version = '1.*', -- stay on stable, avoids v2 breaking changes

    opts = {
        keymap = { preset = 'enter' }, -- or 'super-tab', 'enter', etc.
        snippets = { preset = 'luasnip' },

        appearance = {
            nerd_font_variant = 'mono',
        },
        cmdline = {
            enabled = true,
            keymap = { preset = 'cmdline' }, -- Recommended keymap preset for cmdline
            sources = function()
                local type = vim.fn.getcmdtype()
                -- Commands
                if type == ':' then return { 'cmdline' } end
                -- Searches (Optional: remove if you do not want buffer text in / or ?)
                if type == '/' or type == '?' then return { 'buffer' } end
                return {}
            end,
            completion = {
                menu = { auto_show = true },
            }
        },

        completion = {
            documentation = { auto_show = true },
            ghost_text = { enabled = true },
        },

        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
            providers = {
                lsp = { score_offset = 100 },
            },
        },

        fuzzy = { implementation = 'prefer_rust_with_warning' },
    },
    opts_extend = { 'sources.default' },
}
