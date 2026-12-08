vim.pack.add({ "https://github.com/stevearc/conform.nvim" })
local conform = require("conform")

conform.setup({
    formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        yaml = { "yamlls" },
        markdown = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        lua = { "luafmt" },
        go = { "gopls" },
        py = { "basedpyright" }
    }
})

vim.keymap.set("n", "<leader>f", function ()
    conform.format({ async = false, timeout_ms = 500, lsp_fallback = true })
end)
