vim.pack.add({
  "https://github.com/stevearc/oil.nvim"
})

oil = require("oil")

oil.setup({
  default_file_explorer = true,
  buf_options = {
    buflisted = true,
    bufhidden = "wipe"
  },
  view_options = {
    show_hidden = true
  }
})

vim.keymap.set("n", "<leader>e", oil.open)
