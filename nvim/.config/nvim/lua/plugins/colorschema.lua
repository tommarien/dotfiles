return {
    {
        'folke/tokyonight.nvim',
        lazy = false,
        priority = 1000,
        opts = {
            style = 'night',
            transparent = true,
            on_colors = function(colors)
                colors.comment = require('tokyonight.util').lighten(colors.comment, 0.6)
            end,
            styles = {
                comments = { italic = true },
                sidebars = 'transparent',
                floats = 'transparent',
            },
        },
        config = function(_, opts)
            require('tokyonight').setup(opts)
            vim.cmd('colorscheme tokyonight-night')
        end
    },
}
