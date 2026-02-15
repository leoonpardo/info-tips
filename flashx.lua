
local original_buf = nil
local original_win = nil
local input_buf = nil
local input_win = nil

function _G.input_flash()
    original_buf = vim.api.nvim_get_current_buf()
    original_win = vim.api.nvim_get_current_win()

    input_buf = vim.api.nvim_create_buf(false, true)


    local width, height = 30, 1
    local row = vim.o.lines - height - 2  -- casi abajo del todo
    local col = 1                         -- parte izquierda
    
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
    vim.fn.prompt_setprompt(input_buf, "Buscar: ")
    -- Space → buscar y cerrar
    vim.keymap.set("i", "<Space>", function()
        _G.flash_machine()
    end, { buffer = input_buf })
    vim.cmd("startinsert")
end
_G.caracter_reemplazar = "c"
function _G.flash_machine()
    
    local line = vim.api.nvim_get_current_line()
    local input = line:gsub("^Buscar:%s*", "")
    if input == "" then return end
    vim.api.nvim_win_close(input_win, true)
    vim.api.nvim_buf_delete(input_buf, { force = true })
    _G.caracter_reemplazar = input 
  require("flash").jump({
    pattern = _G.caracter_reemplazar
  })

  vim.schedule(function()
    vim.cmd("normal! ll")
    
  end)
end

vim.keymap.set({'n','x','o'}, 'a', _G.input_flash, { desc = "Flash Jump + derecha" })
