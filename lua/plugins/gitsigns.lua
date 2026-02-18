return {
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("gitsigns").setup({
                -- Configuración de los signos en el margen
                signs = {
                    add          = { text = "▎" },
                    change       = { text = "▎" },
                    delete       = { text = "" },
                    topdelete    = { text = "" },
                    changedelete = { text = "▎" },
                    untracked    = { text = "▎" },
                },
                on_attach = function(bufnr)
                    local gs = package.loaded.gitsigns

                    local function map(mode, l, r, opts)
                        opts = opts or {}
                        opts.buffer = bufnr
                        vim.keymap.set(mode, l, r, opts)
                    end

                    -- --- Navegación entre cambios ---
                    map("n", "]c", function()
                        if vim.wo.diff then return "]c" end
                        vim.schedule(function() gs.next_hunk() end)
                        return "<Ignore>"
                    end, { expr = true, desc = "Siguiente cambio Git" })

                    map("n", "[c", function()
                        if vim.wo.diff then return "[c" end
                        vim.schedule(function() gs.prev_hunk() end)
                        return "<Ignore>"
                    end, { expr = true, desc = "Cambio anterior Git" })

                    -- --- Acciones ---
                    map("n", "<leader>hp", gs.preview_hunk, { desc = "Previsualizar cambio (Hunk)" })
                    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, { desc = "Git Blame" })
                    map("n", "<leader>hd", gs.diffthis, { desc = "Ver Diff" })

                    -- Resetear cambios (útil cuando pruebas lógica en tu ACL de Go)
                    map("n", "<leader>hr", gs.reset_hunk, { desc = "Resetear cambio (Hunk)" })

                    map("n", "<leader>gb", ":Git blame<CR>", { desc = "Git Blame (Archivo completo)" })
                end,
            })
        end,
    },
}
