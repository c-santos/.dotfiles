vim.pack.add({
    "https://github.com/kungfusheep/mfd.nvim",
    "https://github.com/vague-theme/vague.nvim",
    "https://github.com/webhooked/kanso.nvim"
})

require("mfd").setup({ no_italic = true, bright_comments = true })
require("vague").setup({
    italic = false
})
-- require("jellybeans").setup()
require("kanso").setup({
    italics = false,
    transparent = false,
    -- theme = "zen",
    theme = "ink",
    -- theme = "mist"
})
vim.cmd.colorscheme("kanso")
