return {
    -- {
    --     'zbirenbaum/copilot.lua',
    --     cmd = 'Copilot',
    --     event = 'InsertEnter',
    --     enabled = not vim.g.vscode,
    --     config = function()
    --         require('copilot').setup({
    --             suggestion = {
    --                 enabled = false,
    --                 auto_trigger = true,
    --                 keymap = {
    --                     accept = false,
    --                     accept_line = '<M-j>',
    --                     accept_word = '<M-l>',
    --                     dismiss = "<M-e>",
    --                 },
    --             },
    --             panel = { enabled = false },
    --         })
    --     end,
    -- },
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
            'hrsh7th/nvim-cmp'
        },
        opt = true,              -- Set this to true if the plugin is optional
        event = 'InsertCharPre', -- Set the event to 'InsertCharPre' for better compatibility
        priority = 1000,
    },
    {
        'hrsh7th/nvim-cmp',
        event = 'InsertEnter',
        dependencies = {
            'onsails/lspkind.nvim',
            'hrsh7th/cmp-nvim-lsp',
            'hrsh7th/cmp-buffer',
            'hrsh7th/cmp-path',
            'hrsh7th/cmp-cmdline',
            'saadparwaiz1/cmp_luasnip',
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
            'xzbdmw/colorful-menu.nvim',
            'windwp/nvim-autopairs',
        },
        config = function()
            local cmp = require 'cmp'
            local cmp_autopairs = require('nvim-autopairs.completion.cmp')
            local luasnip = require 'luasnip'

            -- Autopairs
            cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())

            -- Disable complete on Agentic
            cmp.setup.filetype('AgenticInput', {
                sources = {}
            })

            cmp.setup({
                formatting = {
                    fields = { "kind", "abbr", "menu" },

                    format = function(entry, vim_item)
                        local kind = require("lspkind").cmp_format({
                            mode = "symbol_text",
                        })(entry, vim.deepcopy(vim_item))
                        local highlights_info = require("colorful-menu").cmp_highlights(entry)

                        -- highlight_info is nil means we are missing the ts parser, it's
                        -- better to fallback to use default `vim_item.abbr`. What this plugin
                        -- offers is two fields: `vim_item.abbr_hl_group` and `vim_item.abbr`.
                        if highlights_info ~= nil then
                            vim_item.abbr_hl_group = highlights_info.highlights
                            vim_item.abbr = highlights_info.text
                        end
                        local strings = vim.split(kind.kind, "%s", { trimempty = true })
                        vim_item.kind = " " .. (strings[1] or "") .. " "
                        vim_item.menu = ""

                        return vim_item
                    end,
                },
                window = {
                    completion = {
                        border = vim.o.winborder,
                        scrollbar = false,
                        winhighlight = 'Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:Visual,Search:None',
                    },
                    documentation = vim.tbl_deep_extend('force', {},
                        cmp.config.window.bordered(),
                        {
                            border = vim.o.winborder,
                            winhighlight = 'Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:Visual,Search:None',
                            max_height = 15,
                            max_width = 60,
                        })
                },
                matching = {
                    disallow_prefix_unmatching = true,
                    disallow_partial_fuzzy_matching = true,
                    disallow_fullfuzzy_matching = true,
                },
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-n>'] = cmp.mapping.select_next_item(),
                    ['<C-p>'] = cmp.mapping.select_prev_item(),
                    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
                    ['<C-f>'] = cmp.mapping.scroll_docs(4),
                    ['<C-Space>'] = cmp.mapping.complete(),
                    ['<C-y>'] = cmp.mapping.confirm({ select = true, behavior = cmp.ConfirmBehavior.Replace }),
                    ['<C-k>'] = cmp.mapping(function()
                        if luasnip.expand_or_locally_jumpable() then
                            luasnip.expand_or_jump()
                        end
                    end, { 'i', 's' }),
                    ['<C-j>'] = cmp.mapping(function()
                        if luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        end
                    end, { 'i', 's' }),
                    ['<C-e>'] = cmp.mapping.abort(),
                    ['<CR>'] = cmp.mapping.confirm({ select = false, behavior = cmp.ConfirmBehavior.Replace }),
                    ['<Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_locally_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { 'i', 's' }),
                    ['<S-Tab>'] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { 'i', 's' })
                }),
                -- Installed sources
                sources = cmp.config.sources({
                    { name = 'luasnip',  keyword_length = 2, },
                    { name = 'nvim_lsp', keyword_length = 2, max_item_count = 20 },
                    { name = "path", },
                }, {
                    { name = "buffer", keyword_length = 4 },
                }),
            })

            -- Set configuration for specific filetype.
            cmp.setup.filetype('gitcommit', {
                sources = cmp.config.sources({
                    { name = 'cmp_git' }, -- You can specify the `cmp_git` source if you were installed it.
                }, {
                    { name = 'buffer' },
                })
            })

            -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
            cmp.setup.cmdline(':', {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = 'path' }
                }, {
                    { name = 'cmdline' }
                })
            })
        end
    },
}
