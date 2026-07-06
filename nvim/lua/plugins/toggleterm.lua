return {
    "akinsho/toggleterm.nvim",  -- Для удобного терминала
    config = function()
        require("toggleterm").setup({
            size = 20,  -- Высота терминала
            open_mapping = [[<C-\>]],  -- Toggle терминала
            direction = "horizontal",  -- Горизонтальный (как в VSCode)
            shade_terminals = true,
        })
    end
}
