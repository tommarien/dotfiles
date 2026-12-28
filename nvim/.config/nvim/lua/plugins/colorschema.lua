return {
    {
        'tommarien/github-plus.nvim',
        -- dir = '~/Projects/tommarien/github-plus.nvim/main',
        lazy = false,
        priority = 1000,
        version = false,
        --- @type GithubPlus.Overrides
        opts = {
            styles = {
                comments = { italic = true },
            },
            transparent = { dark = true },
        },
        config = function(_, opts)
            require('github_plus').setup(opts)
            vim.cmd('colorscheme github_plus')
        end
    },
    {
        'rose-pine/neovim',
        name = 'rose-pine',
        lazy = false,
        priority = 1000,
        opts = {
            variant = 'moon',
            palette = {
                moon = {
                    _nc = '#141415',
                    base = '#18181b',
                    surface = '#1d1d21',
                    overlay = '#2c2c38',
                    subtle = '#8b8ba3',
                    highlight_low = '#1d1d21',
                    highlight_med = '#2a2e30',
                },
            },
        },
        config = function(_, opts)
            require('rose-pine').setup(opts)
            -- vim.cmd('colorscheme rose-pine')
        end
    },
}
