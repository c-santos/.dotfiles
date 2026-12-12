vim.pack.add({
    "https://github.com/nvim-telescope/telescope.nvim"
})

require("telescope").setup({
    defaults = {
        layout_strategy = "flex",
        layout_config = {
            horizontal = {
                width = 0.95,
                height = 0.94,
                prompt_position = "bottom",
            },
            vertical = {
                width = 0.95,
                height = 0.95,
                prompt_position = "bottom",
            },
        },

    }
})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>pf", builtin.find_files)
vim.keymap.set("n", "<leader>pp", builtin.git_files)
vim.keymap.set("n", "<leader>ps", builtin.live_grep)

-- Search string under cursor
vim.keymap.set("n", "<leader>pws", function()
    local word = vim.fn.expand("<cword>")
    builtin.grep_string({ search = word })
end, {})

-- Search string under cursor big
vim.keymap.set("n", "<leader>pWs", function()
    local word = vim.fn.expand("<cWORD>")
    builtin.grep_string({ search = word })
end, {})

vim.keymap.set("n", "<leader>ct", builtin.colorscheme)
vim.keymap.set("n", "<leader>m", builtin.marks)
vim.keymap.set({ "n", "v" }, "<leader>gc", builtin.git_bcommits_range)
vim.keymap.set("n", "<C-f>", builtin.current_buffer_fuzzy_find)


-- Add line number to Telescope preview
vim.api.nvim_create_autocmd('User', {
    pattern = 'TelescopePreviewerLoaded',
    desc = 'Show line number in telescope preview',
    callback = function(args)
        if args.data.filetype ~= "help" then
            vim.wo.number = true
            vim.wo.wrap = true
        elseif args.data.bufname:match("*.csv") then
            vim.wo.wrap = false
        end
    end,
})
