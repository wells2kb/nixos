vim.pack.add({
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
})

require("telescope").setup({
  vimgrep_arguments = {
    "rg",
    "--color=never",
    "--no-heading",
    "--line-number",
    "--column",
    "--smart-case",
    "--hidden",
  },
  file_ignore_patterns = {
    ".git/",
  },
  defaults = {
    mappings = {
      i = {
        ["<esc>"] = require("telescope.actions").close,
      },
    },
  },
})

builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>f", builtin.find_files)
vim.keymap.set("n", "<leader>g", builtin.live_grep)
vim.keymap.set("n", "<leader>s", builtin.git_status)
vim.keymap.set("n", "<leader>k", builtin.keymaps)
vim.keymap.set("n", "<leader>w", builtin.grep_string)
vim.keymap.set("n", "<leader>b", builtin.buffers)
