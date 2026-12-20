vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    -- { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" }
    -- { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" },
})

local parsers = {
    "go",
    "lua",
    "javascript",
    "typescript",
    "python",
    "html",
    "toml",
    "sql",
    "yaml",
    "css",
    "tsx",
    "typescript",
    "gitignore",
    "json",
    "jsdoc",
    "dockerfile",
    "markdown",
    "vimdoc",
    "bash",
    "http"
}


require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd('FileType', {
    pattern = {
        "go",
        "lua",
        "javascript",
        "typescript",
        "python",
        "html",
        "toml",
        "sql",
        "yaml",
        "css",
        "tsx",
        "typescript",
        "gitignore",
        "json",
        "jsdoc",
        "dockerfile",
        "markdown",
        "vimdoc",
        "bash",
        "http"
    },
    callback = function ()
        vim.treesitter.start()
    end
})

local hooks = function(ev)
	local name, kind = ev.data.spec.name, ev.data.kind
	if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
		vim.cmd("TSUpdate")
	end
end
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })

-- require("nvim-treesitter-textobjects").setup({
--     select = {
--         enable = true,
--         lookahead = true,
--         keymaps = {
--             ["a="] = {
--                 query = "@assignment.outer",
--                 desc = "Select outer part"
--             },
--             ["i="] = {
--                 query = "@assignment.inner",
--                 desc = "Select inner part"
--             },
--             ["if"] = {
--                 query = "@function.inner",
--                 desc = "Select inside func"
--             },
--             ["af"] = {
--                 query = "@function.outer",
--                 desc = "Select outside func"
--             },
--             ["aa"] = {
--                 query = "@parameter.outer",
--                 desc = "Select outside argument"
--             },
--             ["ia"] = {
--                 query = "@parameter.inner",
--                 desc = "Select inside argument"
--             },
--             ["ai"] = {
--                 query = "@conditional.outer",
--                 desc = "Select outside conditional"
--             },
--             ["ii"] = {
--                 query = "@conditional.inner",
--                 desc = "Select inside conditional"
--             },
--             ["ic"] = {
--                 query = "@class.inner",
--                 desc = "Select inside class"
--             },
--             ["ac"] = {
--                 query = "@class.outer",
--                 desc = "Select outside class"
--             }
--         }
--     },
--     move = {
--         enable = true,
--         set_jumps = true,
--         goto_next_start = {
--             -- Go to start of next method
--             [']]'] = "@function.outer"
--         },
--         goto_previous_start = {
--             -- Go to start of previous method
--             ['[['] = "@function.outer"
--         }
--     },
--     lsp_interop = {
--         enable = true,
--         border = 'rounded',
--         floating_preview_opts = {},
--         peek_definition_code = {
--             ["gk"] = "@function.outer"
--         }
--     }
-- })
--
-- require("nvim-treesitter-context").setup({
--     enable = true,
--     line_numbers = true,
--     multiline_threshold = 2,
--     max_lines = 2,
--     trim_scope = 'inner'
-- })
