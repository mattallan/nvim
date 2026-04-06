-- lua/plugins/treesitter.lua
vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

local ts = require("nvim-treesitter")

ts.setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

ts.install({ "lua", "vim", "vimdoc" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "vim" },
  callback = function()
    vim.treesitter.start()
  end,
})
