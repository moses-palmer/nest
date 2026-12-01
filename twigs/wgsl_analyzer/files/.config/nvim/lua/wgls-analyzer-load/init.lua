vim.lsp.config('wgsl_analyzer', {
    capabilities = require'nvim-lspconfig-load'.capabilities(),
})
vim.lsp.enable('wgsl_analyzer')
