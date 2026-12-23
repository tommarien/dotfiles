return {
    {
        'abecodes/tabout.nvim',
        lazy = false,
        config = function()
            require('tabout').setup {
                tabkey = '<Tab>',             -- key to trigger tabout, set to an empty string to disable
                backwards_tabkey = '<S-Tab>', -- key to trigger backwards tabout, set to an empty string to disable
                act_as_tab = true,            -- shift content if tab out is not possible
                act_as_shift_tab = false,     -- reverse shift content if tab out is not possible (if your keyboard/terminal supports <S-Tab>)
                default_tab = '<C-t>',        -- shift default action (only at the beginning of a line, otherwise <TAB> is used)
                default_shift_tab = '<C-d>',  -- reverse shift default action,
                enable_backwards = true,      -- well ...
                completion = false,           -- if the tabkey is used in a completion pum
                tabouts = {
                    { open = "'", close = "'" },
                    { open = '"', close = '"' },
                    { open = '`', close = '`' },
                    { open = '(', close = ')' },
                    { open = '[', close = ']' },
                    { open = '{', close = '}' }
                },
                ignore_beginning = true, --[[ if the cursor is at the beginning of a filled element it will rather tab out than shift the content ]]
                exclude = {} -- tabout will ignore these filetypes
            }
        end,
        dependencies = { -- These are optional
            'nvim-treesitter/nvim-treesitter',
            'L3MON4D3/LuaSnip',
        },
        opt = true,              -- Set this to true if the plugin is optional
        event = 'InsertCharPre', -- Set the event to 'InsertCharPre' for better compatibility
        priority = 1000,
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
                ['<Tab>'] = {
                    'select_next',
                    'snippet_forward',
                    function(cmp)
                        local col = vim.fn.col('.') - 0
                        -- only after a word char, so Tab after ( ) etc. reaches tabout
                        if col > 0 and vim.fn.getline('.'):sub(col, col):match('[%w_]') then
                            return cmp.show()
                        end
                    end,
                    'fallback',
                },
                ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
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
