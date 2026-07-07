local Terminal = require("toggleterm.terminal").Terminal
local M = {}

-- Функция для выполнения команды сборки
local function run_build_command(cmd)
    local term = Terminal:new({
        cmd = cmd,
        direction = "horizontal",
        close_on_exit = false,
        hidden = true,
    })
    term:toggle()
end

-- Основная функция запуска сборки
M.build = function()
    local cwd = vim.fn.getcwd()
    local build_config_path = cwd .. "/.build.lua"
    
    if vim.fn.filereadable(build_config_path) == 1 then
        local config = dofile(build_config_path)
        
        if config and config.cmd then
            run_build_command(config.cmd)
        elseif config and config.commands then
            -- Если есть несколько команд, можно сделать выбор через vim.ui.select
            vim.ui.select(config.commands, {
                prompt = "Select build command:",
                format_item = function(item) return item.name end
            }, function(choice)
                if choice then
                    run_build_command(choice.cmd)
                end
            end)
        else
            vim.notify("Invalid .build.lua format", vim.log.levels.ERROR)
        end
    else
        -- Fallback: стандартная команда, если файла нет
        vim.notify("No .build.lua found, using default cmake build", vim.log.levels.WARN)
        run_build_command("cmake --build build")
    end
end

return M
