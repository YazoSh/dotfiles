-- LSP
require("mason-tool-installer").setup({
    ensure_installed = {
        "lua-language-server",
        "stylua",
        "tree-sitter-cli",
    },
})
require("mason").setup()
require("mason-lspconfig").setup()

-- Treesitter
require("nvim-treesitter").setup({
    -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
    install_dir = vim.fn.stdpath("data") .. "/site",
})

require("nvim-treesitter").install({
    "lua",
    "javascript",
    "java",
})

-- Formatting
require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
    },
    formatters = {
        stylua = {
            prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
        },
    },
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "<filetype>" },
    callback = function()
        --enable Highlighting
        vim.treesitter.start()

        -- enable Folds
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.wo[0][0].foldmethod = "expr"

        -- enable Indentation
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

-- Auto complete for config files :)
vim.lsp.config("jsonls", {
    settings = {
        json = {
            schemas = require("schemastore").json.schemas(),
            validate = { enable = true },
        },
    },
})
vim.lsp.enable("jsonls")

-- Code Actions
vim.keymap.set({ "n", "x" }, "<leader>ca", function()
    require("tiny-code-action").code_action()
end, { noremap = true, silent = true })

-- Run formatting on save
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function(args)
        require("conform").format({ bufnr = args.buf })
    end,
})

-- Setu workspace diagnostics
vim.lsp.config("*", {
    on_attach = function(client, bufnr)
        -- some clients support workspace diagnostics natively
        if client:supports_method("workspace/diagnostic", bufnr) then
            vim.lsp.buf.workspace_diagnostics({ client_id = client.id })
        else
            require("workspace-diagnostics").populate_workspace_diagnostics(client, bufnr)
        end
    end,
})
