vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
})

require("telescope").setup({
    pickers = {
        buffers = {
            mappings = {
                i = {
                    ["<C-d>"] = require('telescope.actions').delete_buffer,
                },
                n = {
                    ["dd"] = require('telescope.actions').delete_buffer,
                },
            },
        },
    },
})

local builtin = require("telescope.builtin")
vim.keymap.set('n', '<leader>f', builtin.find_files, { desc = 'Find Files' })
vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = 'Search Recent Files ("." for repeat)' })

vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Find existing buffers' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Search by Grep' })
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = 'Search Help' })
vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = 'Search Keymaps' })
vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = 'Search Select Telescope' })
vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = 'Search current Word' })
vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = 'Search Diagnostics' })
vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = 'Search Resume' })
vim.keymap.set('n', '<leader>sf', function() builtin.lsp_document_symbols({ symbols = { "function", "method" }}) end, { desc = "Functions in file" })

vim.keymap.set('n', '<leader>gs', function()
  require("telescope.builtin").git_status({
    use_git_root = true,
    initial_mode = 'normal',
  })
end, { desc = "Git status" })
vim.keymap.set("n", "<leader>gf", builtin.git_files, { desc = "Git files" })
