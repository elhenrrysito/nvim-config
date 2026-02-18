return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000, -- Asegura que el tema se cargue antes que lo demás
        config = function()
            require("catppuccin").setup({
                flavour = "mocha", -- latte, frappe, macchiato, mocha
                background = {
                    light = "latte",
                    dark = "mocha",
                },
                transparent_background = false, -- Cambia a true si quieres ver tu fondo de pantalla
                show_end_of_buffer = false,     -- Oculta las ~ al final del archivo
                term_colors = true,
                integrations = {
                    telescope = {
                        enabled = true,
                    },
                    treesitter = true,
                    notify = true,
                    mini = {
                        enabled = true,
                        indentscope_color = "",
                    },
                },
            })

            --           vim.cmd.colorscheme "catppuccin"
        end,
    },
    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            require("rose-pine").setup({
                variant = "moon",
            })

            vim.cmd("colorscheme rose-pine")
        end
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "rose-pine",
                    component_separators = { left = "|", right = "|" },
                    section_separators = { left = " ", right = " " }, -- Bordes redondeados o rectos
                    globalstatus = true,                              -- Una sola barra al fondo aunque tengas varios splits
                },
            })
        end,
    },
}
