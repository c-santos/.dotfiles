vim.pack.add({"https://github.com/stevearc/oil.nvim"})

local oil = require("oil")

oil.setup({
    default_file_explorer = true,
    columns = {
        "icon", "size", "mtime"
    },
    view_options = {
        show_hidden = true,
    },
    keymaps = {
        ["<C-h>"] = false,
        ["<C-l>"] = false
    },
})

-- open default file explorer
vim.keymap.set("n", "<leader>pv", function() oil.open() end, { silent = true })
vim.keymap.set("n", "<leader>pd", function() oil.open_float() end, { silent = true })

-- netrw settings
vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro" -- netrw line num

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
