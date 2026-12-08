vim.pack.add({
    "https://github.com/NeogitOrg/neogit"
})

require("neogit").setup()
vim.keymap.set("n", "<leader>gs", ":Neogit<CR>", { silent = true })
vim.keymap.set("n", "<leader>gh", ":DiffviewFileHistory %<CR>")
