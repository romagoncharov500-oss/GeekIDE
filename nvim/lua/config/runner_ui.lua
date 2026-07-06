local telescope = require("telescope")
local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")
local Terminal = require("toggleterm.terminal").Terminal

local M = {}

-- Загружает runners.lua из текущего проекта
local function load_project_runners()
    local cwd = vim.fn.getcwd()
    local runners_path = cwd .. "/runners.lua"
    
    if vim.fn.filereadable(runners_path) == 1 then
        return dofile(runners_path)
    else
        return nil
    end
end

-- Функция запуска команды
local function run_command(cmd)
    local term = Terminal:new({
        cmd = cmd,
        direction = "horizontal",
        close_on_exit = false,
        hidden = true,
    })
    term:toggle()
    
    -- Сохраняем последний запуск в глобальную переменную
    vim.g.last_run_cmd = cmd
end

-- Telescope picker для выбора заготовки
M.select_runner = function()
    local runners = load_project_runners()
    
    if not runners then
        vim.notify("No runners.lua found in project root", vim.log.levels.WARN)
        return
    end
    
    pickers.new({}, {
        prompt_title = "Select Runner",
        finder = finders.new_table({
            results = runners.configs,
            entry_maker = function(entry)
                return {
                    value = entry,
                    display = entry.name,
                    ordinal = entry.name,
                }
            end,
        }),
        attach_mappings = function(prompt_bufnr, map)
            actions.select_default:replace(function()
                actions.close(prompt_bufnr)
                local selection = action_state.get_selected_entry()
                run_command(selection.value.cmd)
            end)
            return true
        end,
    }):find()
end

-- Повтор последнего запуска
M.rerun_last = function()
    if vim.g.last_run_cmd then
        run_command(vim.g.last_run_cmd)
    else
        vim.notify("No previous run", vim.log.levels.WARN)
    end
end

return M
