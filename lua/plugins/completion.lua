-- lua/plugins/completions.lua
return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",     -- Sugerencias del LSP
      "hrsh7th/cmp-buffer",       -- Sugerencias de texto en el archivo actual
      "hrsh7th/cmp-path",         -- Sugerencias de rutas de archivos
      "L3MON4D3/LuaSnip",         -- Motor de snippets
      "saadparwaiz1/cmp_luasnip", -- Fuente de snippets para cmp
      "rafamadriz/friendly-snippets", -- Colección de snippets para Go, Java, etc.
      "onsails/lspkind.nvim",     -- Iconos bonitos estilo VS Code
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind")

      -- Cargar snippets de friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-k>"] = cmp.mapping.select_prev_item(), -- Moverse arriba en el menú
          ["<C-j>"] = cmp.mapping.select_next_item(), -- Moverse abajo
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),     -- Forzar aparición del menú
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Enter para confirmar
        }),
        -- Fuentes de donde cmp sacará información
        sources = cmp.config.sources({
          { name = "nvim_lsp" }, -- Prioridad 1: LSP (Go, Java, Node)
          { name = "luasnip" },  -- Prioridad 2: Snippets
          { name = "buffer" },   -- Prioridad 3: Texto del archivo
          { name = "path" },     -- Prioridad 4: Rutas de archivos
        }),
        formatting = {
          format = lspkind.cmp_format({
            maxwidth = 50,
            ellipsis_char = "...",
          }),
        },
      })
    end,
  },
}
