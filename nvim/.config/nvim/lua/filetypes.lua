-- override md ft settings
vim.api.nvim_exec([[
  augroup md_settings
    autocmd!
    autocmd FileType markdown setlocal wrap linebreak
  augroup END
]], false)
