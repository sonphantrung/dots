vim.lsp.config('qmlls',
	{
		cmd = {"qmlls6"},
        capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities()),
	}
)
