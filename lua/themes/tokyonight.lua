vim.pack.add({
    { src = "https://github.com/folke/tokyonight.nvim" }
})

require("tokyonight").setup({
    style = "night", -- storm, night, moon, day
})

vim.cmd.colorscheme("tokyonight-night")
