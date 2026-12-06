return {
    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    {
        "mawkler/modicator.nvim",
        dependencies = "catppuccin/nvim", -- Add your colorscheme plugin here
        init = function()
            vim.o.cursorline = true
            vim.o.number = true
            vim.o.termguicolors = true
        end,
        opts = {
            show_warnings = true,
        },
    },
    {
        "j-hui/fidget.nvim",
        opts = {},
    },
}
