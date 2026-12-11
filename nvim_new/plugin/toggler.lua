vim.pack.add({
    "https://github.com/nguyenvukhang/nvim-toggler"
})

require("nvim-toggler").setup({
    inverses = {
        ["0"] = "1"
    }
})

vim.keymap.set({ 'n', 'v' }, '<leader>i', require('nvim-toggler').toggle)
