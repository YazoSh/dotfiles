require("catppuccin").setup({
    transparent_background = true,
    auto_integrations = true,
    float = {
        transparent = true, -- makes Telescope and other floating windows transparent
        solid = false,
    },
    integrations = {
        blink_cmp = {
            style = "bordered",
        },
        blink_indent = true,
        blink_pairs = true,
    },
})

vim.cmd.colorscheme("catppuccin-nvim")

-- Setup Lua Line

local function treesitter_active()
    local buf = vim.api.nvim_get_current_buf()
    local highlighter = vim.treesitter.highlighter.active[buf]
    return highlighter and highlighter.tree ~= nil
end

local function treesitter_status()
    local buf = vim.api.nvim_get_current_buf()
    local highlighter = vim.treesitter.highlighter.active[buf]

    if highlighter and highlighter.tree then
        local lang = highlighter.tree:lang()
        return " " .. lang -- Active: icon + parser language (use "TS:" without Nerd Font)
    end

    return " "
end

require("lualine").setup({
    options = {
        theme = "horizon",
    },
    sections = {
        lualine_x = {
            {
                treesitter_status,
                color = function()
                    if treesitter_active() then
                        return { fg = "#98be65" }
                    end
                    return { fg = "#e95678" }
                end,
            },
            "encoding",
            "fileformat",
            "filetype",
        },
    },
})

-- Sync lualine highlight groups to groups used by Modicator
local function sync_modicator_highlights()
    local mode_map = {
        NormalMode = "lualine_a_normal",
        InsertMode = "lualine_a_insert",
        VisualMode = "lualine_a_visual",
        ReplaceMode = "lualine_a_replace",
        CommandMode = "lualine_a_command",
    }

    for mod_group, lualine_group in pairs(mode_map) do
        local hl = vim.api.nvim_get_hl(0, { name = lualine_group, link = false })
        -- Lualine puts the mode accent color in `bg` of lualine_a_*, whereas Modicator reads `fg`
        if hl and hl.bg then
            vim.api.nvim_set_hl(0, mod_group, { fg = hl.bg, bold = true })
        end
    end
end

sync_modicator_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = sync_modicator_highlights,
})

require("modicator").setup({
    highlights = {
        -- Default options for bold/italic
        defaults = {
            bold = true,
            italic = false,
        },
        -- Use `CursorLine`'s background color for `CursorLineNr`'s background
        use_cursorline_background = false,
        lualine = { enabled = true },
    },
})
