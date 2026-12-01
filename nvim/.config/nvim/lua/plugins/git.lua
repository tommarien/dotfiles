return {
    {
        "tpope/vim-fugitive",
        opt = true,
        enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
        cmd = {
            "G", "Git", "Gdiffsplit", "Gvdiffsplit", "Gedit", "Gsplit",
            "Gread", "Gwrite", "Ggrep", "Glgrep", "Gmove",
            "Gdelete", "Gremove", "Gbrowse",
        },
    },
    {
        'lewis6991/gitsigns.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
        version = '*',
        opts = {
            signs = {
                add    = { text = '▌' },
                change = { text = '▌' },
            },
            on_attach = function(buffer)
                local gs = require('gitsigns')

                local function map(mode, l, r, desc)
                    vim.keymap.set(mode, l, r, { buffer = buffer, desc = desc })
                end

                -- stylua: ignore start
                map('n', ']h', function()
                    if vim.wo.diff then
                        vim.cmd.normal({ ']c', bang = true })
                    else
                        gs.nav_hunk('next')
                    end
                end, "Next Hunk")
                map("n", "[h", function()
                    if vim.wo.diff then
                        vim.cmd.normal({ '[c', bang = true })
                    else
                        gs.nav_hunk('prev')
                    end
                end, 'Prev Hunk')
                map("n", "]H", function() gs.nav_hunk("last") end, "Last Hunk")
                map("n", "[H", function() gs.nav_hunk("first") end, "First Hunk")
                map({ "n", "v" }, "<leader>ghs", ":Gitsigns stage_hunk<CR>", "Stage Hunk")
                map({ "n", "v" }, "<leader>ghr", ":Gitsigns reset_hunk<CR>", "Reset Hunk")
                map("n", "<leader>ghS", gs.stage_buffer, "Stage Buffer")
                map("n", "<leader>ghu", gs.undo_stage_hunk, "Undo Stage Hunk")
                map("n", "<leader>ghR", gs.reset_buffer, "Reset Buffer")
                map("n", "<leader>ghp", gs.preview_hunk_inline, "Preview Hunk Inline")
                map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, "Blame Line")
                map("n", "<leader>ghB", function() gs.blame() end, "Blame Buffer")
                map("n", "<leader>ghd", gs.diffthis, "Diff This")
                map("n", "<leader>ghD", function() gs.diffthis("~") end, "Diff This ~")
                map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "GitSigns Select Hunk")
            end,
        },
    },
    {
        "esmuellert/codediff.nvim",
        event = "VeryLazy",
        enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
        init = function()
            vim.api.nvim_create_autocmd("User", {
                pattern = "CodeDiffOpen",
                callback = function() require("render-markdown").disable() end,
            })
            vim.api.nvim_create_autocmd("User", {
                pattern = "CodeDiffClose",
                callback = function() require("render-markdown").enable() end,
            })
        end,
        opts = {
            explorer = {
                view_mode = "tree",
            },
            keymaps = {
                view = {
                    quit = { "q", "<Esc>" },
                    next_file = "<Tab>",
                    prev_file = "<S-Tab>",
                },
            },
        },
    },
}
