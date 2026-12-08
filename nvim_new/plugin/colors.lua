vim.pack.add({
    "https://github.com/kungfusheep/mfd.nvim",
    "https://github.com/vague-theme/vague.nvim"
})

require("mfd").setup({ no_italic = true, bright_comments = true })
require("vague").setup({
    italic = false
})
vim.cmd.colorscheme("catppuccin")
