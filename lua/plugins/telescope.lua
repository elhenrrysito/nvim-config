-- lua/plugins/telescope.lua
return {
    {
        'nvim-telescope/telescope.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            local builtin = require('telescope.builtin')
            -- Atajos de teclado específicos para Telescope
            vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Buscar Archivos" })
            vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Buscar Texto (Grep)" })
            vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Buscar Buffers" })
            vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "Buscar en la Ayuda" })
        end
    }
}
