local opt = vim.opt

opt.number = true           -- Muestra números de línea
opt.relativenumber = true   -- Números relativos (clave para moverte rápido con j/k)
opt.mouse = "a"             -- Permite usar el ratón (útil para scroll o redimensionar)
opt.cursorline = true       -- Resalta la línea donde está el cursor
opt.termguicolors = true    -- Colores reales en la terminal (necesario para temas modernos)
opt.signcolumn = "yes"      -- Siempre muestra la columna de señales

-- --- Comportamiento de Edición (Tabulaciones y Sangría) ---
opt.expandtab = true        -- Convierte tabs en espacios
opt.shiftwidth = 4          -- Tamaño de la sangría
opt.tabstop = 4             -- Espacios que ocupa un tab
opt.smartindent = true      -- Sangría inteligente automática
opt.breakindent = true      -- Mantiene la sangría en líneas envueltas

-- --- Búsqueda ---
opt.ignorecase = true       -- Ignora mayúsculas al buscar
opt.smartcase = true        -- Si incluyes una mayúscula en la búsqueda, se vuelve sensible
opt.hlsearch = false        -- No dejar resaltada la última búsqueda (menos distracción)

-- --- Sistema y Rendimiento ---
opt.clipboard = "unnamedplus" -- Sincroniza con el portapapeles del sistema
opt.updatetime = 250          -- Tiempo de respuesta más rápido (ms) para plugins
opt.timeoutlen = 300          -- Tiempo de espera para completar una secuencia de teclas
opt.undofile = true           -- Guarda el historial de "undo" incluso después de cerrar el archivo
opt.swapfile = false          -- No crea archivos .swp (molestos en proyectos modernos)

-- --- Split (Divisiones de pantalla) ---
opt.splitright = true       -- Los nuevos splits verticales van a la derecha
opt.splitbelow = true       -- Los nuevos splits horizontales van abajo
