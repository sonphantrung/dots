local M = {}
local x = vim.diagnostic.severity
local map_set = vim.keymap.set

local clients = {'clangd', 'bashls', 'qmlls', 'pyright', 'lua_ls', 'gopls'}

local config = {
       signs = { text = { [x.ERROR] = "󰅙", [x.WARN] = "", [x.INFO] = "󰋼", [x.HINT] = "󰌵" } },
       virtual_text = true,
       underline = true,
       update_in_insert = true,
}
local lsp_group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true })

vim.diagnostic.config(config)

vim.lsp.enable(clients)

-- lspconfig
function M.on_attach(_, bufnr)
  local opts = { buffer = bufnr, silent = true }
  opts = { desc = "go to declaration" }
  map_set('n', 'gD', vim.lsp.buf.declaration, opts)
  opts = {desc = "go to definition"}
  map_set('n', 'gd', vim.lsp.buf.definition, opts)
  opts = {desc = "show refs"}
  map_set('n', 'gr', vim.lsp.buf.references, opts)
  opts = {desc = "show implementations"}
  map_set('n', 'gi', vim.lsp.buf.implementation, opts)
  opts = {desc = "rename symbol"}
  map_set('n', '<leader>rn', vim.lsp.buf.rename, opts)
end

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        M.on_attach(_, args.buf)
    end
})

vim.o.completeopt = "menuone,noselect,popup"

return M
