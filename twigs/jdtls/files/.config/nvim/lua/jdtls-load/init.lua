vim.cmd('packadd! jdtls')

local bundles = {
    vim.fn.glob(
        '~/.local/lib/jdtls/plugins/bundles/*.jar', 1),
}

local wrapper_checksums_override = {}
for line in io.lines(vim.fn.expand('~/.config/jdtls/gradle-checksums')) do
    table.insert(wrapper_checksums_override, {
        sha256 = line,
        allowed = true,
    })
end


-- We cannot use vim.lsp.config(...) and vim.lsp.enable(...) width jdtls, since
-- we are required to use start_or_attach in the ftplugin file to gain access
-- to extended functionality; simply export the configuration to use
return {
    cmd = {'jdtls'},
    capabilities = require'nvim-lspconfig-load'.capabilities(),
    init_options = {
        bundles = bundles,
        settings = {
            java = {
                imports = {
                    gradle = {
                        wrapper = {
                            checksums = wrapper_checksums_override,
                        },
                    },
                },
            },
        },
    },
    settings = {
        java = {
            inlayHints = {
                formatParameters = {
                    enabled = true,
                },
            },
        },
    },
}
