local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.g.maplocalleader = " "

keymap("n", "<leader>w", ":w<CR>", { desc = "Guardar archivo" })
keymap("n", "<leader>q", ":q<CR>", { desc = "Salir" })

keymap("i", "jk", "<ESC>", opts)

-- --- Navegación de Ventanas (Splits) ---

-- Moverse entre paneles con Ctrl + h/j/k/l (igual que en Vim)
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Redimensionar paneles con las flechas
keymap("n", "<C-Up>", ":resize -2<CR>", opts)
keymap("n", "<C-Down>", ":resize +2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Mantener el bloque seleccionado al indentar (en modo visual)
-- Por defecto, Neovim quita la selección después de indentar una vez
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Mover líneas de texto hacia arriba o abajo (estilo VS Code)
keymap("n", "<A-j>", ":m .+1<CR>==", opts)
keymap("n", "<A-k>", ":m .-2<CR>==", opts)
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- Al pegar sobre texto seleccionado, no perder lo que tenías en el portapapeles
keymap("v", "p", '"_dP', opts)
