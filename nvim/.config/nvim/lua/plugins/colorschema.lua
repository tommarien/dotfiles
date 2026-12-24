return {
    {
        'vague-theme/vague.nvim',
        priority = 1000,
        lazy = false,
        opts = {},
        config = function(_, opts)
            require('vague').setup(opts)
            vim.cmd('colorscheme vague')
        end
    }
}
