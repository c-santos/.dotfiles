vim.pack.add({
    { src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' }
})

require("mini.pairs").setup()

local mini_pick = require("mini.pick")
mini_pick.setup({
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
mini_pick.registry.files_hidden = function()
    local command = {
        'rg',
        '--files',
        '--hidden',
        '--glob', '!.git/',
        '--glob', '!node_modules/',
    }

    local show_with_icons = function(buf_id, items, query)
        return mini_pick.default_show(buf_id, items, query, { show_icons = true })
    end

    return mini_pick.builtin.cli(
        { command = command },
        { source = { name = 'Files (with hidden)', show = show_with_icons } }
    )
end

vim.keymap.set("n", "<leader>pf", "<CMD>Pick files_hidden<CR>")
vim.keymap.set("n", "<leader>pp", "<CMD>Pick files_hidden tool='git'<CR>")
vim.keymap.set("n", "<leader>ps", "<CMD>Pick grep_live<CR>")
vim.keymap.set("n", "<leader>pb", "<CMD>Pick buffers<CR>")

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
