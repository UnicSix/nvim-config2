return {
    "mason-org/mason.nvim",
    opts = {
        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗",
            },
        },
    },
    config = function()
        require("mason").setup()

        vim.lsp.config["clice"] = {
            cmd = { "clice", "serve" },
            filetypes = { "c", "cpp" },
            root_markers = { ".clangd", },
        }
        vim.lsp.config["lua_ls"] = {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = {"vim"}
                    },
                    completion = {
                        callSnippet = "Replace"
                    },
                },
            }
        }

        vim.lsp.enable("clice")
        vim.lsp.enable("lua_ls")
    end,
}

