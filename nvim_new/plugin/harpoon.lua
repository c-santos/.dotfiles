vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    { src = 'https://github.com/ThePrimeagen/harpoon', version = 'harpoon2' },
})

local harpoon = require("harpoon")
harpoon.setup()

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
vim.keymap.set("n", "<C-o>", function() harpoon:list():next() end)
vim.keymap.set("n", "<C-i>", function() harpoon:list():prev() end)
