_G.input_tabx = false
_G.input_activo = false
_G.input_modex = false


function _G.toggle_tabx()
    local buf = vim.api.nvim_get_current_buf()
    if not _G.input_tabx then
        vim.api.nvim_set_keymap("v", "<tab>", "<Esc><C-d>v", { noremap = true, silent = true })
        vim.api.nvim_set_keymap("v", "<Space>", "<Esc><C-u>v", { noremap = true, silent = true })
        vim.schedule(function()
            vim.cmd("normal! v")

        end)	                
    else
        vim.keymap.set("v", "<Tab>", ">gv", { noremap = true, silent = true })
        vim.keymap.set("v", "<Space>", "<gv", { noremap = true, silent = true })
        print("mode Tab")   
    end
    _G.input_tabx = not _G.input_tabx
end

vim.api.nvim_set_keymap('v',';', '<Esc>:lua _G.toggle_tabx()<CR>', { noremap = true, silent = true })
    
function _G.toggle_modex()
    local buf = vim.api.nvim_get_current_buf()
    if not _G.input_modex then
       
        vim.api.nvim_set_keymap('n', '<Tab>', 'u', { noremap = true, silent = true })
        vim.api.nvim_set_keymap('n', '<Space>' ,'<C-r>', { noremap = true, silent = true })
        print("mode undo-redo")       
    else
       
        vim.api.nvim_set_keymap("n", "<Tab>", ":lua _G.get_search_next()<CR>", { noremap = true, silent = true })
        vim.api.nvim_set_keymap("n", "<Space>", ":lua _G.get_search_prev()<CR>", { noremap = true, silent = true })
        
        print("mode buscar")       
    end

    _G.input_modex = not _G.input_modex
end

vim.api.nvim_set_keymap("v", "<CR>", ":lua _G.toggle_modex()<CR>", { noremap = true, silent = true })
        
function _G.toggle_input_relativo()
    local buf = vim.api.nvim_get_current_buf()
    local keys = { m= "8", n= "7", b= "9", u= "6", o= "5", p= "4", j= "3", k= "2", l= "1", h= "0" }

    if not _G.input_activo then
        for key, val in pairs(keys) do
            vim.api.nvim_buf_set_keymap(buf, "i", key, val, { noremap = true, silent = true })
        end
    else
        for key, _ in pairs(keys) do
            -- Solo eliminar si el mapeo existe
            if vim.fn.maparg(key, "i", false, true).buffer == 1 then
                vim.api.nvim_buf_del_keymap(buf, "i", key)
            end
        end
    end

    _G.input_activo = not _G.input_activo
end

vim.api.nvim_set_keymap("i", "<Tab><BackSpace>", "<Esc>:lua _G.toggle_input_relativo()<CR>a", { noremap = true, silent = true })

function _G.get_search_next()
vim.fn.feedkeys("/\\c" .. vim.fn.escape(pal_buscar, "/\\") .. "\n", "n")
end
 
vim.api.nvim_set_keymap("n", "<Tab>", ":lua _G.get_search_next()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<Space>", ":lua _G.get_search_prev()<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap('n',';', 'i', { noremap = true, silent = true })


