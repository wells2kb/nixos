vim.lsp.config('tsc', {
  cmd = { 'pnpm', 'tsc', '--lsp', '--stdio' },
  filetypes = { 'typescript', 'typescriptreact', 'javascript', 'javascriptreact' },
  root_dir = vim.fs.root(0, { 'package.json', 'tsconfig.json', '.git' }),
})

vim.lsp.enable('tsc')
