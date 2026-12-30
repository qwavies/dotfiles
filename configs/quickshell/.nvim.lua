vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client then
      client.server_capabilities.semanticTokensProvider = nil
    end
  end
})

vim.lsp.config("qmlls", {
  cmd = { "qmlls6", "-E" },
  root_markers = { "shell.qml", ".qmlls.ini", ".git" }
})

vim.lsp.enable("qmlls")
