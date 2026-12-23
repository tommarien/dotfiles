return {
    -- {
    --     'tommarien/github-plus.nvim',
    --     -- dir = '~/Projects/tommarien/github-plus.nvim/main',
    --     lazy = false,
    --     priority = 1000,
    --     version = false,
    --     --- @type GithubPlus.Overrides
    --     opts = {
    --         styles = {
    --             comments = { italic = true },
    --         },
    --         transparent = { dark = true },
    --     },
    --     config = function(_, opts)
    --         require('github_plus').setup(opts)
    --         -- vim.cmd('colorscheme github_plus')
    --     end
    -- },
    {
        'vague-theme/vague.nvim',
        priority = 1000,
        lazy = false,
        opts = {
            -- transparent = true
        },
        config = function(_, opts)
            require('vague').setup(opts)
            vim.cmd('colorscheme vague')
        end
    }
}
