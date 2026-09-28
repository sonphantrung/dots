vim.lsp.config('clangd',
    {
        cmd = { "clangd22" },
        capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities()),
        root_markers =
            {
                ".clangd",
                ".clang-tidy",
                ".clang-format",
                "compile_commands.json",
                "compile_flags.txt",
                "configure.ac",
                ".git"
            },
        single_file_support = true
    }
)

