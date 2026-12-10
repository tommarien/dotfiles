local utils = require('utils')

-- Remove search highlighting
vim.keymap.set({ 'n', 'v', 'i' }, '<Esc>', function()
    vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace 'nvim.multicursor', 0, -1)
    if vim.v.hlsearch == 1 then
        vim.cmd 'nohlsearch | redraw!'
    end
    return '<Esc>'
end, { desc = 'Remove search highlighting and multicursors', expr = true, silent = true })

if not vim.g.vscode then
    -- Exit terminal mode
    utils.map('t', '<Esc>', '<C-\\><C-N>', { desc = "Exit Terminal mode", silent = true })
end

-- Splits
if vim.g.vscode then
    utils.map(
        'n',
        '<leader>|',
        function() require('vscode').action('workbench.action.splitEditorRight') end,
        { desc = 'Vertical split', silent = true }
    )
    utils.map(
        'n',
        '<leader>-',
        function() require('vscode').action('workbench.action.splitEditorDown') end,
        { desc = 'Horizontal split', silent = true }
    )
else
    utils.map('n', '<leader>|', ':vsplit<CR>', { desc = 'Vertical split', silent = true })
    utils.map('n', '<leader>-', ':split<CR>', { desc = 'Horizontal split', silent = true })
end

-- Better scrolling
utils.map('n', "<C-u>", "<C-u>zz")
utils.map('n', "<C-d>", "<C-d>zz")
utils.map('n', "<C-f>", "<C-f>zz")
utils.map('n', "<C-b>", "<C-b>zz")
utils.map("n", "n", "nzzzv")
utils.map("n", "N", "Nzzzv")

-- Better indent handling
utils.map("v", "<", "<gv")
utils.map("v", ">", ">gv")

-- Move lines up/down
utils.map('v', 'K', ":m '<-2<CR>gv=gv")
utils.map('v', 'J', ":m '>+1<CR>gv=gv")

-- Copy to clipboard
utils.map({ 'n', 'v' }, '<leader>y', [["+y]], { desc = 'Copy selection to clipboard' })
utils.map('n', '<leader>Y', [["+Y]], { desc = 'Copy lines to clipboard' })
utils.map('n', '<leader>cp', function()
    vim.fn.setreg('+', vim.fn.expand('%'))
end, { desc = 'Copy relative file to clipboard' })

-- Visual select last pasted value
utils.map('n', 'gp', '`[v`]', { desc = 'Select last paste' })

-- Black hole register (yanky replaces this)
-- utils.map('x', '<leader>p', [["_dP]])

if vim.g.vscode then
    -- Pane handling
    utils.map('n', '<C-h>', function() require('vscode').action('workbench.action.focusLeftGroup') end)
    utils.map('n', '<C-l>', function() require('vscode').action('workbench.action.focusRightGroup') end)
    utils.map('n', '<C-k>', function() require('vscode').action('workbench.action.focusBelowGroup') end)
    utils.map('n', '<C-j>', function() require('vscode').action('workbench.action.focusAboveGroup') end)

    --Find
    utils.map('n', '<leader>ff', function() require('vscode').action('workbench.action.quickOpen') end)
    utils.map('n', '<leader>fg', function() require('vscode').action('workbench.action.quickOpen') end)

    --Lsp
    utils.map('n', '<leader>rn', function() require('vscode').action('editor.action.rename') end)
end

-- Build in undotree
vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>u", require("undotree").open)
