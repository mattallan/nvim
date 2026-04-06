vim.pack.add({'https://github.com/folke/which-key.nvim'})

require("which-key").setup({
  icons = {
    mappings = false,
    rules = false,
  },
})

require("which-key").add({
    { "<leader>s", group = "Search" },
    { "<leader>g", group = "Git" },
})
