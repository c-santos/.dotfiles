vim.pack.add({ "https://github.com/stevearc/conform.nvim" })
local conform = require("conform")

conform.setup({
    formatters_by_ft = {
        javascript = { "oxfmt" },
        typescript = { "oxfmt" },
        javascriptreact = { "oxfmt" },
        typescriptreact = { "oxfmt" },
        yaml = { "yamlls" },
        markdown = { "oxfmt" },
        css = { "oxfmt" },
        html = { "oxfmt" },
        json = { "oxfmt" },
        lua = { "oxfmt" },
        go = { "gopls" },
        py = { "oxfmt" }
    }
})

vim.keymap.set("n", "<leader>f", function ()
    conform.format({ async = false, timeout_ms = 500, lsp_fallback = true })
end)
