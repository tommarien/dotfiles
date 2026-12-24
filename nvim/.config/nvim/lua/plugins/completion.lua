return {
    {
        'nvim-mini/mini.keymap',
        version = false,
        event = 'InsertEnter',
        config = function()
            local map_multistep = require('mini.keymap').map_multistep
            map_multistep('i', '<Tab>', { 'blink_next', 'luasnip_next', 'jump_after_close' })
            map_multistep('i', '<S-Tab>', { 'blink_prev', 'luasnip_prev', 'jump_before_open' })
            require('mini.keymap').map_combo('i', 'jk', '<BS><BS><Esc>')
            require('mini.keymap').map_combo('i', 'jj', '<BS><BS><Esc>')
        end,
    },
    {
        'saghen/blink.cmp',
        version = '1.*',
        event = { 'InsertEnter', 'CmdlineEnter' },
        dependencies = {
            'xzbdmw/colorful-menu.nvim',
            {
                'L3MON4D3/LuaSnip',
                dependencies = {
                    'rafamadriz/friendly-snippets',
                },
                build = 'make install_jsregexp',
                config = function()
                    require('luasnip.loaders.from_vscode').lazy_load()
                end
            },
        },
        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            enabled = function()
                -- Disable complete on Agentic
                return vim.bo.filetype ~= 'AgenticInput'
            end,
            keymap = {
                preset = 'none',
                ['<C-n>'] = { 'select_next', 'fallback' },
                ['<C-p>'] = { 'select_prev', 'fallback' },
                ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
                ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
                ['<C-x><C-o>'] = { 'show', 'show_documentation', 'hide_documentation' },
                ['<C-y>'] = { 'select_and_accept' },
                ['<C-e>'] = { 'cancel', 'fallback' },
                ['<CR>'] = { 'accept', 'fallback' },
                ['<C-k>'] = { 'snippet_forward', 'fallback' },
                ['<C-j>'] = { 'snippet_backward', 'fallback' },
            },
            completion = {
                -- like nvim-cmp: nothing preselected, selecting inserts the item
                list = { selection = { preselect = false, auto_insert = true } },
                menu = {
                    scrollbar = false,
                    draw = {
                        columns = { { 'kind_icon' }, { 'label', gap = 1 } },
                        components = {
                            label = {
                                text = function(ctx)
                                    return require('colorful-menu').blink_components_text(ctx)
                                end,
                                highlight = function(ctx)
                                    return require('colorful-menu').blink_components_highlight(ctx)
                                end,
                            },
                        },
                    },
                },
                documentation = {
                    auto_show = true,
                    window = { max_height = 15, max_width = 60 },
                },
            },
            snippets = { preset = 'luasnip' },
            sources = {
                default = { 'snippets', 'lsp', 'path', 'buffer' },
                providers = {
                    snippets = { min_keyword_length = 2 },
                    lsp = { min_keyword_length = 2, max_items = 20 },
                    buffer = { min_keyword_length = 4 },
                },
            },
        },
    },
}
