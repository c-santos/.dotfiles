vim.pack.add({
    { src = 'https://github.com/folke/snacks.nvim' }
})

require("snacks").setup({
    indent = {
        priority = 1,
        enabled = false,
        char = "│"
    },
    picker = {
        priority = 1,
        enabled = true
    },
    notifier = { enabled = true }
})
