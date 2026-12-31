return {
    {
        'tpope/vim-sleuth',
        init = function()
            vim.g.sleuth_go_defaults = 'ts=4'
            vim.g.sleuth_make_defaults = 'ts=4'
        end,
    },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        opts = {}
    },
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        build = "cd app && yarn install",
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
        end,
        ft = { "markdown" },
    },
    {
        'MeanderingProgrammer/render-markdown.nvim',
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {
            file_types = { "markdown", "md", "AgenticChat" },
        }
    },
    {
        'JoosepAlviste/nvim-ts-context-commentstring',
        event = 'VeryLazy',
        opts = {
            enable_autocmd = false,
        },
        config = function(_, opts)
            require('ts_context_commentstring').setup(opts)

            -- native gc reads 'commentstring' through vim.filetype.get_option
            local get_option = vim.filetype.get_option
            vim.filetype.get_option = function(filetype, option)
                return option == 'commentstring'
                    and require('ts_context_commentstring.internal').calculate_commentstring()
                    or get_option(filetype, option)
            end
        end,
    },
    {
        'kylechui/nvim-surround',
        version = '^3.0.0',
        event = 'VeryLazy',
        opts = {}
    },
    {
        'echasnovski/mini.ai',
        event = 'VeryLazy',
        version = '*',
        opts = function()
            local spec_treesitter = require('mini.ai').gen_spec.treesitter
            return {
                n_lines = 500,
                custom_textobjects = {
                    c = spec_treesitter({
                        a = '@class.outer',
                        i = '@class.inner'
                    }),
                    F = spec_treesitter({
                        a = '@function.outer',
                        i = '@function.inner'
                    }),
                    o = spec_treesitter({
                        a = { '@conditional.outer', '@loop.outer' },
                        i = { '@conditional.inner', '@loop.inner' },
                    })
                },
                mappings = {
                    -- Otherwise they conflict with buildins vin/van
                    around_next = 'A',
                    inside_next = 'I',
                }
            }
        end
    },
    -- {
    --     'jinh0/eyeliner.nvim',
    --     event = 'VeryLazy',
    --     opts = {
    --         highlight_on_key = true,
    --         dim = true,
    --     }
    -- },
    {
        'stevearc/conform.nvim',
        event = 'VeryLazy',
        cmd = { 'ConformInfo' },
        keys = {
            {
                '<leader>F',
                function()
                    require('conform').format({
                        async = true,
                        lsp_fallback = true,
                    })
                end,
                mode = '',
                desc = 'Format buffer',
            },
        },
        opts = function()
            return {
                formatters_by_ft = {
                    css = { 'prettierd' },
                    html = { 'prettierd' },
                    javascript = { 'prettierd' },
                    ["javascript.jsx"] = { 'prettierd' },
                    ["javascriptreact"] = { 'prettierd' },
                    json = { 'prettierd' },
                    jsonc = { 'prettierd' },
                    markdown = { 'prettierd' },
                    scss = { 'prettierd' },
                    typescript = { 'prettierd' },
                    ["typescript.tsx"] = { 'prettierd' },
                    ["typescriptreact"] = { 'prettierd' },
                    yaml = { 'prettierd' }
                },
                format_on_save = function(bufnr)
                    -- Disable with a global or buffer-local variable
                    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                        return
                    end
                    return { timeout_ms = 500, lsp_format = 'fallback' }
                end,
            }
        end,
        init = function()
            vim.api.nvim_create_user_command('Format', function(args)
                local range = nil
                if args.count ~= -1 then
                    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
                    range = {
                        start = { args.line1, 0 },
                        ['end'] = { args.line2, end_line:len() },
                    }
                end
                require('conform').format({ async = true, lsp_format = 'fallback', range = range })
            end, { range = true })

            vim.api.nvim_create_user_command('FormatDisable', function(args)
                if args.bang then
                    -- FormatDisable! will disable formatting just for this buffer
                    vim.b.disable_autoformat = true
                else
                    vim.g.disable_autoformat = true
                end
            end, {
                desc = 'Disable autoformat-on-save',
                bang = true,
            })

            vim.api.nvim_create_user_command('FormatEnable', function()
                vim.b.disable_autoformat = false
                vim.g.disable_autoformat = false
            end, {
                desc = 'Re-enable autoformat-on-save',
            })
        end
    },
    {
        'folke/snacks.nvim',
        priority = 1000,
        lazy = false,
        ---@type snacks.Config
        opts = {
            bigfile = { enabled = true },
            gitbrowse = { enabled = true },
            image = { enabled = true },
            indent = {
                enabled = true,
                scope = {
                    enabled = false
                }
            },
            input = { enabled = true },
            picker = {
                enabled = true,
                layout = { layout = { backdrop = false } },
            },
            notifier = { enabled = true },
            quickfile = { enabled = true },
        },
        config = function(_, opts)
            require('snacks').setup(opts)
            vim.api.nvim_create_user_command('GitBrowse', function()
                local snacks = require('snacks');
                snacks.gitbrowse()
            end, {
                desc = 'Open the repo of the active file in the browser',
            })
        end
    },
    {
        'stevearc/aerial.nvim',
        keys = {
            { '<leader>o', vim.cmd.AerialToggle, desc = 'AerialToggle' },
        },
        opts = {
            on_attach = function(bufnr)
                vim.keymap.set('n', '[a', '<cmd>AerialPrev<CR>', { buffer = bufnr })
                vim.keymap.set('n', ']a', '<cmd>AerialNext<CR>', { buffer = bufnr })
            end,
        },
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
            'nvim-tree/nvim-web-devicons'
        },
    },
    {
        'smjonas/live-command.nvim',
        event = 'VeryLazy',
        main = 'live-command',
        version = '*',
        opts = {
            commands = {
                Norm = { cmd = 'norm' },
                S = { cmd = 'Subvert' },
            },
        },
    },
    {
        'tpope/vim-abolish',
        event = 'VeryLazy',
    },
    {
        'smart-splits-nvim/smart-splits.nvim',
        version = '^3.0.0',
        dependencies = {
            {
                'rawnly/smart-splits-backend-rex',
                opts = {
                    -- bin = 'rex',     -- name or path of the rex executable
                    -- timeout = 2000,  -- ms to wait for a rex command
                },
            },
        },
        opts = {
            mux = {
                backend = 'smart-splits-backend-rex',
            },
        },
        lazy = false,
        keys = {
            { '<c-h>',  function() require('smart-splits').move_cursor_left() end },
            { '<c-j>',  function() require('smart-splits').move_cursor_down() end },
            { '<c-k>',  function() require('smart-splits').move_cursor_up() end },
            { '<c-l>',  function() require('smart-splits').move_cursor_right() end },
            { '<c-\\>', function() require('smart-splits').move_cursor_previous() end },
            { '<a-h>',  function() require('smart-splits').resize_left() end },
            { '<a-j>',  function() require('smart-splits').resize_down() end },
            { '<a-k>',  function() require('smart-splits').resize_up() end },
            { '<a-l>',  function() require('smart-splits').resize_right() end },
        },
    },
    {
        'ThePrimeagen/harpoon',
        keys = {
            { '<leader>ha', function() require("harpoon.mark").add_file() end,        desc = 'Add mark' },
            { '<leader>hs', function() require("harpoon.ui").toggle_quick_menu() end, desc = 'Show marks' },
            { '<leader>h1', function() require("harpoon.ui").nav_file(1) end,         desc = 'Navigate to mark 1' },
            { '<leader>h2', function() require("harpoon.ui").nav_file(2) end,         desc = 'Navigate to mark 2' },
            { '<leader>h3', function() require("harpoon.ui").nav_file(3) end,         desc = 'Navigate to mark 3' },
            { '<leader>h4', function() require("harpoon.ui").nav_file(4) end,         desc = 'Navigate to mark 4' },
        },
        dependencies = 'nvim-lua/plenary.nvim',
    },
    {
        'vuki656/package-info.nvim',
        event = { 'BufRead package.json' },
        dependencies = 'MunifTanjim/nui.nvim',
        opts = {
            autostart = false,
        },
        config = true,
    },
    {
        'dmtrKovalenko/fff.nvim',
        build = function()
            require('fff.download').download_or_build_binary()
        end,
        version = '*',
        opts = {
            layout = {
                prompt_position = 'top',
            },
            hl = {
                normal = 'NormalFloat',
                matched = 'SnacksPickerMatch',
                grep_match = 'SnacksPickerMatch',
            },
        },
        lazy = false,
    },
    {
        'folke/trouble.nvim',
        opts = {}, -- for default options, refer to the configuration section for custom setup.
        cmd = 'Trouble',
        keys = {
            {
                '<leader>xX',
                '<cmd>Trouble diagnostics toggle<cr>',
                desc = 'Diagnostics (Trouble)',
            },
            {
                '<leader>xx',
                '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',
                desc = 'Buffer Diagnostics (Trouble)',
            },
            {
                '<leader>xl',
                '<cmd>Trouble loclist toggle<cr>',
                desc = 'Location List (Trouble)',
            },
            {
                '<leader>xq',
                '<cmd>Trouble qflist toggle<cr>',
                desc = 'Quickfix List (Trouble)',
            },
        },
    },
    {
        'smoka7/hop.nvim',
        opts = {
            keys = 'etovxqpdygfblzhckisuran',
        },
        keys = {
            { '<leader>s', mode = { 'n', 'x', 'o' }, function() require('hop').hint_char1() end, desc = 'Jump' },
            {
                'f',
                function() require('hop').hint_char1({ direction = require('hop.hint').HintDirection.AFTER_CURSOR, current_line_only = true }) end,
                mode = '',
                desc = 'Hop forward',
            },
            {
                'F',
                function()
                    require('hop').hint_char1({
                        direction = require('hop.hint').HintDirection.BEFORE_CURSOR,
                        current_line_only = true,
                    })
                end,
                mode = '',
                desc = 'Hop backward',
            },
            {
                't',
                function()
                    require('hop').hint_char1({
                        direction = require('hop.hint').HintDirection.AFTER_CURSOR,
                        current_line_only = true,
                        hint_offset = -1,
                    })
                end,
                mode = '',
                desc = 'Hop till forward',
            },
            {
                'T',
                function()
                    require('hop').hint_char1({
                        direction = require('hop.hint').HintDirection.BEFORE_CURSOR,
                        current_line_only = true,
                        hint_offset = 1,
                    })
                end,
                mode = '',
                desc = 'Hop till backward',
            },
        },
    }
}
