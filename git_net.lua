-- Variables globales
_G.path_filex = "manuel"
_G.name_rama = "venecia"
_G.local_switch = "init"

local input_buf, input_win
local term_buf, term_win, term_job
    
-- Crear terminal persistente
local function open_terminal()
  term_buf = vim.api.nvim_create_buf(false, true)
  
  -- Abrimos la ventana pero NO le damos el foco (segundo argumento: false)
  term_win = vim.api.nvim_open_win(term_buf, false, {
    relative = "editor",
    width = 80,
    height = 15,
    row = 2,
    col = 5,
    style = "minimal",
    border = "rounded",
  })
  
  -- Cambiamos a la ventana de la terminal momentáneamente para iniciar bash
  -- y asegurar que las opciones de scroll se apliquen al buffer correcto
  vim.api.nvim_win_call(term_win, function()
    term_job = vim.fn.termopen("bash")
    -- Desactivamos números de línea para que se vea más limpio
    vim.wo.number = false
    vim.wo.relativenumber = false
  end)
end

-- Enviar comando al terminal con auto-scroll forzado
local function send_cmd(cmd)
  vim.api.nvim_chan_send(term_job, "cd " .. _G.path_filex .. " && " .. cmd .. "\n")
  
  -- Forzamos a la ventana de la terminal a bajar hasta la última línea
  if term_win and vim.api.nvim_win_is_valid(term_win) then
    local line_count = vim.api.nvim_buf_line_count(term_buf)
    vim.api.nvim_win_set_cursor(term_win, {line_count, 0})
  end
end
-- Enviar comando al terminal
local function send_cmd(cmd)
  -- Aseguramos que el comando termine en salto de línea
  vim.api.nvim_chan_send(term_job, "cd " .. _G.path_filex .. " && " .. cmd .. "\n")
end

-- Cerrar input y terminal (opcional cerrar terminal al terminar)
function _G.close_inputx()
  if input_win and vim.api.nvim_win_is_valid(input_win) then
    vim.api.nvim_win_close(input_win, true)
  end
  _G.local_switch = "init" -- Resetear estado
  print("Proceso terminado :)")
end

-- Input prompt
function _G.input_git_net()
  _G.path_filex = vim.fn.expand("%:p:h")

  -- 1. Abrir Terminal primero
  open_terminal()

  -- 2. Crear Input Buffer
  input_buf = vim.api.nvim_create_buf(false, true)
  local width, height = 40, 1
  local row = vim.o.lines - 4
  local col = 2
  
  input_win = vim.api.nvim_open_win(input_buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
  })

  vim.bo[input_buf].buftype = "prompt"
  vim.fn.prompt_setprompt(input_buf, "Git init? (Space=Yes / Enter=Exit): ")

  -- Keymaps
  vim.keymap.set("i", "<Space>", function()
    _G.git_command()
  end, {buffer = input_buf})

  vim.keymap.set("i", "<CR>", function()
    _G.close_inputx()
  end, {buffer = input_buf})

  -- Forzar el foco y el modo insertar
  vim.api.nvim_set_current_win(input_win)
  vim.cmd("startinsert")
end

-- Flujo de comandos mejorado
function _G.git_command()
  if _G.local_switch == "init" then
    send_cmd("git init")
    vim.fn.prompt_setprompt(input_buf, "Link GitHub? (Space=Next): ")
    _G.local_switch = "link"

  elseif _G.local_switch == "link" then
    -- Intenta leer el json
    local filepath = _G.path_filex .. "/data_git.json"
    local ok, content = pcall(vim.fn.readfile, filepath)
    if not ok then 
        print("Error: No se encontró data_git.json")
        return 
    end
    
    local data = vim.fn.json_decode(table.concat(content, "\n"))
    send_cmd(string.format("git remote add origin %s", data["path_url"]))
    vim.fn.prompt_setprompt(input_buf, "Nombre Rama: ")
    _G.local_switch = "rama"

  elseif _G.local_switch == "rama" then
    -- Obtener texto escrito por el usuario en el prompt
    local line = vim.api.nvim_get_current_line()
    local rama = line:match(": %s*(.*)$") or "main"
    _G.name_rama = rama ~= "" and rama or "main"
    
    send_cmd(string.format("git checkout -b %s", _G.name_rama))
    vim.fn.prompt_setprompt(input_buf, "Ejecutar Add? (Space): ")
    _G.local_switch = "add"

  elseif _G.local_switch == "add" then
    send_cmd("git add .") -- Simplificado para añadir todo
    vim.fn.prompt_setprompt(input_buf, "Commit? (Space): ")
    _G.local_switch = "commit"

  elseif _G.local_switch == "commit" then
    send_cmd(string.format("git commit -m '%s'", _G.name_rama))
    vim.fn.prompt_setprompt(input_buf, "Push? (Space): ")
    _G.local_switch = "push"

  elseif _G.local_switch == "push" then
    send_cmd(string.format("git push -u origin %s", _G.name_rama))
    vim.fn.prompt_setprompt(input_buf, "Finalizado. Enter para cerrar.")
    _G.local_switch = "done"
  end
end
