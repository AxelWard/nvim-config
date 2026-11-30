local cmp = require('cmp')
local cmp_select = { behavior = cmp.SelectBehavior.Select }
local cmp_mappings = cmp.mapping.preset.insert({
  ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
  ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
  ['<C-y>'] = cmp.mapping.confirm({ select = true }),
  ['<C-Space>'] = cmp.mapping.complete()
})

cmp.setup({
  sources = {
    { name = 'nvim_lsp' },
    { name = 'buffer' },
  },
  snippit = {
    expand = function(args)
      vim.snippet.expand(args.body)
    end,
  },
  mapping = cmp_mappings
})

local project_library_path = vim.env.NVM_INC 
print(project_library_path)
local cmd = {"ngserver", "--stdio", "--tsProbeLocations", project_library_path , "--ngProbeLocations", project_library_path}

vim.lsp.config('angularls', {
  cmd = cmd,
})

vim.lsp.config('zls', {
  cmd = { '/home/axel/packages/zls/zig-out/bin/zls' },
  filetypes = { 'zig' },
  root_markers = { 'build.zig' }
})

vim.lsp.enable("angularls")
vim.lsp.enable("ts_ls")
vim.lsp.enable("zls")
vim.lsp.enable("csharp_ls")
vim.lsp.enable("gdscript")
vim.lsp.enable("clangd")
vim.lsp.enable("gopls")
