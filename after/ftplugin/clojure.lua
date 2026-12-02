vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    -- fireplace.vim overrides this and the replacement has less info
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { silent = true, buffer = args.buf })
  end,
})
