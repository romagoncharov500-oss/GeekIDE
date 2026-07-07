return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "jay-babu/mason-nvim-dap.nvim",
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
    },
    config = function()
        -- 1. Настраиваем Mason и просим установить codelldb
        require("mason-nvim-dap").setup({
            ensure_installed = { "codelldb" },
            -- Автоматически настраивает известные адаптеры
            handlers = {}, 
        })

        local dap = require('dap')
        local dapui = require('dapui')
        dapui.setup()

        -- 2. Ручная настройка адаптера codelldb (самый надежный способ)
        dap.adapters.codelldb = {
            type = 'server',
            port = "${port}",
            executable = {
                command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
                args = { "--port", "${port}" },
            }
        }

        -- 3. Базовая конфигурация для C++
        dap.configurations.cpp = {
            {
                name = "Launch file",
                type = "codelldb",
                request = "launch",
                program = function()
                    return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/build/', 'file')
                end,
                cwd = '${workspaceFolder}',
                stopAtEntry = false,
            },
        }

        -- 4. Функция для загрузки проектных конфигов
        local function load_project_dap()
            local cwd = vim.fn.getcwd()
            local dap_config_path = cwd .. "/.dap.lua"
            if vim.fn.filereadable(dap_config_path) == 1 then
                dofile(dap_config_path)
            end
        end

        vim.api.nvim_create_autocmd("DirChanged", {
            callback = load_project_dap,
        })
        load_project_dap()

        -- 5. Хоткеи
        vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Continue" })
        vim.keymap.set("n", "<Leader>b", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
        
        vim.keymap.set("n", "<leader>rd", function()
            require('telescope').extensions.dap.configurations {}
        end, { desc = "Debug: Pick Config" })
    end
}
