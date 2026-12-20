vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/hrsh7th/nvim-cmp",
    "https://github.com/hrsh7th/cmp-nvim-lsp",
    "https://github.com/hrsh7th/cmp-buffer",
    "https://github.com/hrsh7th/cmp-path",
    "https://github.com/hrsh7th/cmp-cmdline",
    "https://github.com/hrsh7th/cmp-nvim-lsp-signature-help",
    "https://github.com/j-hui/fidget.nvim",
    "https://github.com/ray-x/lsp_signature.nvim"
    -- "https://github.com/saghen/blink.lib",
    -- "https://github.com/saghen/blink.cmp"
})

local ensure_installed = {
    "lua_ls", "tsc", "gopls", "jsonls", "docker_language_server", "basedpyright", "vimls", "yamlls"
}

-- local cmp = require('blink.cmp')
-- cmp.build():pwait()
-- cmp.setup({
--     keymap = {
--         ['<C-n>'] = { 'select_next'}
--     },
--     completion = {
--         list = { selection = { preselect = false, auto_insert = false } },
--         menu = { auto_show = true, border = "rounded" },
--         documentation = { auto_show = true, auto_show_delay_ms = 500, window = { border = "rounded" } },
--         ghost_text = { enabled = false }
--     },
--     cmdline = { enabled = true },
--     signature = { enabled = true, window = { border = "rounded" } }
-- })
--
-- local caps = cmp.get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities())

-- require("fidget").setup()

local cmp = require("cmp")

local caps = vim.tbl_deep_extend(
    "force", {}, vim.lsp.protocol.make_client_capabilities(), require("cmp_nvim_lsp").default_capabilities()
)

cmp.setup({
    mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete({ select = true }),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true })
    }),
    sources = cmp.config.sources({
            { name = "nvim_lsp" }
        },
        {
            { name = "buffer" }
        }, { name = "nvim_lsp_signature_help" })
})

-- Completion for buffer search
cmp.setup.cmdline({ "/", "?" }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = "buffer" }
    }
})

-- Completion for cmdline search
cmp.setup.cmdline(":", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
            { name = "path" }
        },
        {
            { name = "cmdline" }
        }),
    matching = { disallow_symbol_nonprefix_matching = false }
})

require("mason").setup({
    automatic_enable = true
})



require("mason-lspconfig").setup({
    ensure_installed = ensure_installed,
    handlers = {
        function(server_name)
            vim.lsp.config(server_name, {
                capabilities = caps,
            })
        end
    }
})

-- DIAGNOSTICS
vim.diagnostic.config({
    virtual_text = true,
    float = {
        focusable = false,
        style = "minimal",
        signs = true,
        underline = true,
        border = "rounded",
        source = true,
        header = ""
    }
})
vim.keymap.set("n", "D", vim.diagnostic.open_float)

-- Signature help
local signature_help = {
    bind = true,
    handler_opts = {
        border = "rounded",
    },
    hint_prefix = {
        above = "↙ ",
        current = "← ",
        below = "↖ ",
    },
}
require("lsp_signature").setup(signature_help)

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client ~= nil and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
        local function set(mode, lhs, rhs, desc)
            if desc then
                desc = "LSP: " .. desc
            end
            vim.keymap.set(mode, lhs, rhs, { desc = desc, buf = ev.buf })
        end

        local builtin = require("telescope.builtin")

        set("n", "gd", builtin.lsp_definitions, "[G]oto [D]efinition")
        set("n", "gr", builtin.lsp_references, "[G]oto [R]eferences")
        set("n", "gi", builtin.lsp_implementations, "[G]oto [I]mplementation")

        set("n", "K", vim.lsp.buf.hover, "Hover documentation.")
        set("n", "<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction")
        set("n", "<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")
        set("n", "gb", "<c-t>", "[G]o [b]ack with tagstack")
    end
})

-- don't insert first in completion dialog
vim.cmd("set completeopt+=noselect")

-- don't create newline when selecting completion
vim.keymap.set("i", '<CR>', function()
    return vim.fn.pumvisible() == 1 and '<C-y>' or '<CR>'
end, { expr = true }
)

-- vim.o.autocomplete = true

-- ---@type table<number, { token: lsp.ProgressToken, msg: string, done: boolean } []>
-- local progress = vim.defaulttable()
-- vim.api.nvim_create_autocmd("LspProgress", {
--     ---@param ev { data: { client_id: integer, params: lsp.ProgressParams } }
--     callback = function (ev)
--         local client = vim.lsp.get_client_by_id(ev.data.client_id)
--         local value = ev.data.params.value --[[@as {percentage?: number, title?: string, message?: string, kind: "begin" | "report" | "end"}]]
--         if not client or type(value) ~= "table" then
--             return
--         end
--         local p = progress[client.id]
--
--         for i = 1, #p + 1 do
--             if i == #p + 1 or p[i].token == ev.data.params.token then
--                 p[i] = {
--                     token = ev.data.params.token,
--                     msg = ("[%3d%%] %s%s"):format(
--                         value.kind == "end" and 100 or value.percentage or 100, value.title or "",
--                         value.message and (" **%s**"):format(value.message) or ""
--                     ),
--                     done = value.kind == "end"
--                 }
--                 break
--             end
--         end
--
--         local msg = {} ---@type string[]
--         progress[client.id] = vim.tbl_filter(function (v)
--             return table.insert(msg, v.msg) or not v.done
--         end, p)
--
--         local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
--         vim.notify(table.concat(msg, "\n"), "info", {
--             id = "lsp_progress",
--             title = client.name,
--             opts = function (notif)
--                 notif.icon = #progress[client.id] == 0 and " "
--                     or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
--             end
--         })
--     end
-- })
