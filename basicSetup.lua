vim.opt.foldmethod = 'indent'
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.fillchars = "fold: "
vim.opt.foldtext = "getline(v:foldstart)"
vim.opt.wrap = false
local indent_cache = ""
function CaptureIndent()
  local line = vim.api.nvim_get_current_line()
  indent_cache = line:match("^%s*") or ""
  print("Indentation captured")
end
-- Configuración de indentación: tabs de 4 espacios
vim.opt.tabstop = 4      -- número de espacios que representa un tab
vim.opt.shiftwidth = 4   -- número de espacios para cada nivel de indentación
vim.opt.expandtab = true -- convierte tabs en espacios
vim.opt.softtabstop = 4  -- número de espacios al presionar <Tab>
vim.opt.hlsearch = false

-- Aplica la indentación capturada a la línea actual
function ApplyIndent()
  local line = vim.api.nvim_get_current_line()
  local new_line = indent_cache .. line:gsub("^%s*", "")
  vim.api.nvim_set_current_line(new_line)
  print("Indentation applied")
end
  
vim.api.nvim_set_keymap('v','v', '<Esc>ggvG', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','<F2>', ':', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','r', '<Esc>qa', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','f', '<Esc>@a', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','q', 'zo', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','gc', 'V', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','m', 'viw', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','f', 'ma', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','j', 'v`a', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','y', 'zc', {noremap = true, silent = true })
vim.api.nvim_set_keymap('v','q', '<Esc>zR', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','d', '<Esc><C-w>w:q!<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','y', '<Esc>zM', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','t', '<Esc>:q!<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','b', ':vsplit<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','b', '<Esc>:tabnew<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','n', ':tabnext<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v','n', '<Esc><C-w>w', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i',';', '<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n','<F5>', ':', { noremap = true, silent = true })
 
vim.api.nvim_set_keymap('n', 'u', '"+yy', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'w', '"+p', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'x', 'dd', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'r', '"+dd', { noremap = true, silent = true })
  
vim.api.nvim_set_keymap('v', 'u', '"+yy<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'r', '"+dd<Esc>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '<BackSpace>', '<Del>', { noremap = true, silent = true })
 
vim.api.nvim_set_keymap('n', 'p', '<Up>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'o', '<Down>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'p', '<Up>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'o', '<Down>', { noremap = true, silent = true })


vim.api.nvim_set_keymap('v', 'e', '<Right>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'k', '<Left>', { noremap = true, silent = true })

vim.api.nvim_set_keymap('n', 'e', '<Right>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', 'k', '<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'w', '<Esc>^', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 's', '<Esc>$a', { noremap = true, silent = true })
vim.keymap.set("n", "<BackSpace>", "v", { noremap = true, silent = true })
vim.keymap.set("i", "<Tab><Space>", "<Esc>:call append(line('.'), repeat(' ', indent('.')))<CR>ja<Tab>", { noremap = true, silent = true })
  
vim.api.nvim_set_keymap('n', 's', ':w!<CR>', { noremap = true, silent = true })
 
vim.keymap.set("v", "<Tab>", ">gv", { noremap = true, silent = true })
vim.keymap.set("v", "<Space>", "<gv", { noremap = true, silent = true })
 
  
vim.api.nvim_set_keymap('i',"<Tab><CR>", '<Right><Esc>:lua CaptureIndent()<CR>i<CR><Esc>:lua ApplyIndent()<CR><Up>o', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>i', '+', { noremap = true, silent = true })

vim.api.nvim_set_keymap('i','<Tab>;', '<Right>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>t', '*', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>v', '-', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>w', ',', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>e', '$', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>r', '()<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>a', ':', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>s', '.', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>d', '=', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>f', '/', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>z', '<><Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>x', '&', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>c', '""<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>n', '\\', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>m', '|', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>b', '!', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>p', '[]<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>o', '@', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>u', ';', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>l', "''<Left>", { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>g', '{}<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>j', '``<Left>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>q', '#', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>y', '%', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i','<Tab>h', '?', { noremap = true, silent = true })

vim.api.nvim_set_keymap('i','<Tab>k', '_', { noremap = true, silent = true })


-- En tu init.lua
vim.keymap.set("v", "j", function()
  -- Abre terminal en split arriba
  vim.cmd("aboveleft split | term")
  -- Mueve el cursor a la ventana de abajo
  vim.cmd("wincmd j")
end, { noremap = true, silent = true })


-- Función: enviar la línea actual del cursor al terminal de arriba
function send_current_line_to_term()
  -- Mover a la ventana de abajo
  vim.cmd("wincmd j")

  -- Obtener la línea actual (donde está el cursor)
  local line = vim.fn.getline(".")

  -- Volver a la ventana de arriba (donde está la terminal)
  vim.cmd("wincmd k")

  -- Obtener el buffer actual (terminal)
  local bufnr = vim.api.nvim_get_current_buf()

  -- Obtener el canal asociado al terminal
  local chan = vim.b.terminal_job_id
  if chan then
    -- Enviar la línea al terminal con salto de línea
    vim.fn.chansend(chan, line .. "\n")
  else
    print("No hay terminal activo en este buffer")
  end

  -- Volver a la ventana de abajo
  vim.cmd("wincmd j")
end
vim.api.nvim_set_keymap('n', 'gt', ':lua send_current_line_to_term()<CR><Esc>', { noremap = true, silent = true })

-- Función: cerrar/eliminar el buffer de la terminal de arriba estando abajo
local function close_terminal_above()
  -- Ir a la ventana de arriba
  vim.cmd("wincmd k")

-- Obtener el buffer de esa ventana
  local bufnr = vim.api.nvim_get_current_buf()

  -- Cerrar el buffer (forzar si es terminal)
  vim.cmd("bd! " .. bufnr)

  -- Volver a la ventana de abajo
  vim.cmd("wincmd j")
end

-- Mapeo: <leader>q cierra el buffer de la terminal de arriba
vim.keymap.set("n", "gv", close_terminal_above, { noremap = true, silent = true })
