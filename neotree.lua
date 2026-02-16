vim.keymap.set('n', 't', function()
  vim.fn.setreg('+', vim.fn.expand('%:p:h'))
end, { desc = "Copiar carpeta del buffer actual" })

-- Configuración básica de Neo-tree
require("neo-tree").setup({
  close_if_last_window = true,
  filesystem = {
    filtered_items = {
      hide_dotfiles = false,
      hide_gitignored = true,
    },
  },
    use_default_mappings = false, -- desactiva los mappings por defecto
  window = {
    mappings = {
      [";"]  = "navigate_up",     -- moverte al directorio padre
      ["<Tab>"] = "set_root",        -- entrar en el directorio
      ["<CR>"]    = "open",            -- abrir archivo
      ["q"]       = "close_window",    -- cerrar Neo-tree
    ["a"]        = "add",             -- crear nuevo archivo o directorio
    ["r"]        = "rename",          -- renombrar archivo/directorio
    ["d"]        = "delete",          -- eliminar archivo/directorio
    -- 📋 COPIAR / PEGAR
      ["c"] = "copy",   -- copiar
      ["x"] = "cut",    -- cortar / mover
      ["p"] = "paste",  -- pegar   
    }
  }
})

-- Abrir Neo-tree en la carpeta del buffer actual
vim.keymap.set("v", "x", function()
  local path = vim.fn.expand("%:p:h")
  vim.cmd("Neotree dir=" .. path)
end, { desc = "Abrir Neo-tree en la carpeta del buffer actual" })
-- Configuración de Kanagawa
require('kanagawa').setup({
    theme = "dragon", -- Elige "dragon", "wave" o "lotus"
    background = {
        dark = "dragon",
        light = "lotus"
    },
})

-- Cargar el esquema de colores
vim.cmd("colorscheme kanagawa")
