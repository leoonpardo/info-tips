
local uv = vim.loop
function _G.run_server_sql()
local client = uv.new_tcp()
client:connect("127.0.0.1", 3000, function(err)
    if err then
        print("Error:", err)
        return
    end
    client:write("manuel")
    client:close()
end)
end

--vim.api.nvim_set_keymap("n", "<", ":lua _G.run_server_sql()<CR>" ,{ noremap = true, silent= true})

local base = "/home/octopus/Documents/sql"
local sql_user = "SA"
local sql_pass = "TuContraseña123!"
local sql_host = "localhost,1433"

-- Ejecutar consulta en terminal
local function sql_consulta()
  vim.cmd("vsplit | terminal")
  local job_id = vim.b.terminal_job_id
  if job_id then
    local cmd = string.format(
      "cd %s && sqlcmd -S %s -U %s -P '%s' -C -i bufer.sql\n",
      base, sql_host, sql_user, sql_pass
    )
    vim.fn.chansend(job_id, cmd)
  else
    print("No se pudo abrir terminal")
  end
end

-- Preparar buffer maestro
local function bufer_master()
    -- Sobrescribir bufer.sql con bufer_two.sql
  vim.system({ "cp", base .. "/bufer_two.sql", base .. "/bufer.sql" })

  -- Concatenar bufer_tres.sql al final de bufer.sql
  vim.system({ "sh", "-c", "cat " .. base .. "/bufer_tres.sql >> " .. base .. "/bufer.sql" })

end

function Set_bufer_tres()
  local clipboard = vim.fn.getreg('+')  -- contenido del portapapeles
  local file = base .. "/bufer_tres.sql"

  -- Escribir el contenido del portapapeles en el archivo
  local f = io.open(file, "w")
  if f then
    f:write(clipboard)
    f:close()
  else
    print("Error: no se pudo abrir el archivo")
  end
end


-- Keymaps
function Set_bufer_master()
  Set_bufer_tres()
  bufer_master()
  sql_consulta()
end 

function Set_bufer_master_pyqt()
  Set_bufer_tres()
  bufer_master()
  run_server_sql()  
end
--comando no view en tabla
vim.api.nvim_set_keymap('v', 'W', 'ma"+y<CR>`a:lua Set_bufer_master()<CR><Esc>', { noremap = true, silent = true })
--view qery en pyqt tabla
vim.api.nvim_set_keymap('v', '<', 'ma"+y<CR>`a:lua Set_bufer_master_pyqt()<CR><Esc>', { noremap = true, silent = true })
-- fijar encabesado
vim.api.nvim_set_keymap('v', 'Y', 'ma"+y<CR>`a:lua Set_bufer_two()<CR><Esc>', { noremap = true, silent = true })

function Set_bufer_two()
  local clipboard = vim.fn.getreg('+')  -- contenido del portapapeles
  local file = base .. "/bufer_two.sql"

  -- Escribir el contenido del portapapeles en el archivo
  local f = io.open(file, "w")
  if f then
    f:write(clipboard)
    f:close()
  else
    print("Error: no se pudo abrir el archivo")
  end
end
