vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' }
})

require("mini.pairs").setup()

require("mini.pick").setup({
    config = {
        mappings = {
            scroll_down = '<C-n>',
            scroll_up = '<C-p>'
        },
        window = {
            prompt_caret = '█'
            -- prompt_caret = '▏'
        }
    }
})

-- vim.keymap.set("n", "<leader>pf", "<CMD>Pick files<CR>")
vim.keymap.set("n", "<leader>pf", function ()
    Snacks.picker.files()
end)
vim.keymap.set("n", "<leader>pp", "<CMD>Pick files tool='git'<CR>")
vim.keymap.set("n", "<leader>ps", "<CMD>Pick grep_live<CR>")

require("mini.extra").setup()

local hipatterns = require("mini.hipatterns")

hipatterns.setup({
    highlighters = {
        -- Highlight standalone 'FIXME', 'HACK', 'TODO', 'NOTE'
        fixme = { pattern = "%f[%w]()FIXME()%f[%W]", group = "MiniHipatternsFixme" },
        hack = { pattern = "%f[%w]()HACK()%f[%W]", group = "MiniHipatternsHack" },
        todo = { pattern = "%f[%w]()TODO()%f[%W]", group = "MiniHipatternsTodo" },
        note = { pattern = "%f[%w]()NOTE()%f[%W]", group = "MiniHipatternsNote" },

        -- Highlight hex color strings (`#rrggbb`) using that color
        hex_color = hipatterns.gen_highlighter.hex_color()
    }
})
