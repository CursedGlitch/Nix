local map = vim.keymap.set

-- Definir la tecla líder (Leader key) como la barra espaciadora
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Guardar archivo rápido con <leader> + w
map("n", "<leader>w", ":w<CR>", { desc = "Guardar archivo" })

-- Salir rápido con <leader> + q
map("n", "<leader>q", ":q<CR>", { desc = "Salir" })

-- Limpiar el resaltado de búsquedas con Escape
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Limpiar búsqueda" })

-- Moverse cómodamente entre ventanas divididas
map("n", "<C-h>", "<C-w>h", { desc = "Ir a ventana izquierda" })
map("n", "<C-l>", "<C-w>l", { desc = "Ir a ventana derecha" })
map("n", "<C-j>", "<C-w>j", { desc = "Ir a ventana abajo" })
map("n", "<C-k>", "<C-w>k", { desc = "Ir a ventana arriba" })
