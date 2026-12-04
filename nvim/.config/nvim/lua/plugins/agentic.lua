-- sidekick ignores `focus` for external (rex) panes, so focus the attached one ourselves
local function send_and_focus(opts)
    require('sidekick.cli').send(opts)
    vim.defer_fn(function()
        local state = require('sidekick.cli.state').get({ attached = true })[1]
        local block = state and state.session.rex_block_id
        if block then
            vim.system({ 'rex', '-s', vim.env.REX_SESSION, 'focus', block })
        end
    end, 50)
end

return {
    {
        'linw1995/nvim-mcp',
        build = 'cargo install --path .',
        enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
        opts = {},
    },
    {
        'folke/sidekick.nvim',
        dependencies = {
            "tommarien/sidekick-rex.nvim",
        },
        config = function(_, opts)
            require("sidekick-rex").setup()
            require("sidekick").setup(opts)
            -- sidekick doesn't focus external (rex) panes, so do it on attach
            vim.api.nvim_create_autocmd('User', {
                pattern = 'SidekickCliAttach',
                callback = function(ev)
                    local block = (ev.data.id or ''):match('^rex (.+)$')
                    if block then
                        vim.system({ 'rex', '-s', vim.env.REX_SESSION, 'focus', block })
                    end
                end,
            })
        end,
        opts = {
            -- add any options here
            nes = {
                enabled = false,
            },
            cli = {
                tools = {
                    -- nvim-mcp sockets are named nvim-mcp.<project>.<pid>.sock; lets claude pick the right nvim
                    claude = { env = { NVIM_PID = tostring(vim.fn.getpid()) } },
                },
                mux = {
                    enabled = true,
                    backend = vim.env.REX_SESSION and "rex" or "tmux",
                    create = "split",
                    split = { size = 0.3 },
                },
            },
        },
        keys = {
            {
                '<leader>ac',
                function() require('sidekick.cli').select({ filter = { installed = true } }) end,
                desc = 'Select CLI',
            },
            {
                "<leader>as",
                function()
                    require("sidekick.cli").select({ filter = { installed = true } })
                end,
                desc = "Select CLI",
            },
            {
                '<leader>af',
                function() send_and_focus({ msg = '{file}' }) end,
                desc = 'Send File',
            },
            {
                '<leader>at',
                function() send_and_focus({ msg = '{this}' }) end,
                mode = { 'x', 'n' },
                desc = 'Send This',
            },
            {
                '<leader>ap',
                function() require('sidekick.cli').prompt() end,
                mode = { 'n', 'x' },
                desc = 'Sidekick Select Prompt',
            },
            {
                '<leader>aa',
                function() require('sidekick.cli').toggle({ name = 'claude' }) end,
                desc = 'Sidekick Toggle Claude',
            },
        },
    },
}
