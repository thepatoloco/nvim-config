local shared = {
  updateImportsOnFileMove = { enabled = 'always' },
  inlayHints = {
    parameterNames = { enabled = 'literals' },
    functionLikeReturnTypes = { enabled = true },
  },
}
return {
        cmd = { 'vtsls', '--stdio' },
        filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
        root_markers = {
                { 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lock', 'bun.lockb' },
                '.git',
        },
        init_options = { hostInfo = 'neovim' },
        settings = {
                vtsls = { autoUseWorkspaceTsdk = true }, -- use the project's TypeScript version
                typescript = shared,
                javascript = shared,
        },
}
