return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end
    },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {},
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls", "gopls", "ts_ls", "rust-analyzer" }
            })
        end
    },
    {
        "neovim/nvim-lspconfig",
        event = "VeryLazy",
        config = function()
            vim.lsp.enable("lua_ls")
            vim.lsp.enable("gopls")
            vim.lsp.enable("ts_ls")
            vim.lsp.enable("rust-analyzer")

            local capabilities = require('cmp_nvim_lsp').default_capabilities()

            vim.lsp.config('lua_ls', {
                capabilities = capabilities,
            })

            vim.lsp.config('gopls', {
                capabilities = capabilities,
            })

            vim.lsp.config('ts_ls', {
                capabilities = capabilities,
            })

            vim.lsp.config('rust-analyzer', {
                capabilities = capabilities,
            })

            -- 2. Configuración moderna de Diagnósticos (Soluciona el aviso de 'deprecated' de tu foto)
            -- En lugar de sign_define, usamos la tabla de signs moderna
            vim.diagnostic.config({
                virtual_text = { prefix = '●', spacing = 4 },
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = "󰅚 ",
                        [vim.diagnostic.severity.WARN]  = "󰀪 ",
                        [vim.diagnostic.severity.HINT]  = "󰌶 ",
                        [vim.diagnostic.severity.INFO]  = "󰋽 ",
                    },
                },
                underline = true,
                update_in_insert = false,
                severity_sort = true,
            })

            -- Dentro de tu función on_attach en lsp.lua
            local keymap = vim.keymap.set

            -- Función auxiliar para mezclar la descripción con las opciones base
            local function opts(desc)
                return { buffer = bufnr, silent = true, desc = desc }
            end

            -- Definiciones e Implementaciones con Telescope
            keymap("n", "gd", require('telescope.builtin').lsp_definitions, opts("Ir a Definición (Telescope)"))
            keymap("n", "gi", require('telescope.builtin').lsp_implementations, opts("Ir a Implementación (Telescope)"))
            keymap("n", "gr", require('telescope.builtin').lsp_references, opts("Ver Referencias (Telescope)"))

            -- Navegación y utilidades nativas
            keymap("n", "gD", vim.lsp.buf.declaration, opts("Ir a Declaración"))
            keymap("n", "K", vim.lsp.buf.hover, opts("Ver Documentación"))
            keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts("Acciones de Código"))
            keymap("n", "<leader>rn", vim.lsp.buf.rename, opts("Renombrar Variable"))
        end
    },
}
