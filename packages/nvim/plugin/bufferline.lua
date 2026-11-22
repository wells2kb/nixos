vim.pack.add({
  "https://github.com/akinsho/bufferline.nvim"
})

bufferline = require("bufferline")
bufferline.setup({
  options = {
    numbers = function(opts)
      return string.format("%s", opts.ordinal - 1)
    end,
    diagnostics = "nvim_lsp",
    separator_style = {"|", "|"},
    buffer_close_icon = "",
  },
})

vim.keymap.set("n", "<leader>0", function() bufferline.go_to_buffer(1, true) end)
vim.keymap.set("n", "<leader>1", function() bufferline.go_to_buffer(2, true) end)
vim.keymap.set("n", "<leader>2", function() bufferline.go_to_buffer(3, true) end)
vim.keymap.set("n", "<leader>3", function() bufferline.go_to_buffer(4, true) end)
vim.keymap.set("n", "<leader>4", function() bufferline.go_to_buffer(5, true) end)
vim.keymap.set("n", "<leader>5", function() bufferline.go_to_buffer(6, true) end)
vim.keymap.set("n", "<leader>6", function() bufferline.go_to_buffer(7, true) end)
vim.keymap.set("n", "<leader>7", function() bufferline.go_to_buffer(8, true) end)
vim.keymap.set("n", "<leader>8", function() bufferline.go_to_buffer(9, true) end)
vim.keymap.set("n", "<leader>9", function() bufferline.go_to_buffer(10, true) end)

vim.keymap.set("n", "<S-Tab>", function() bufferline.cycle(-1) end)
vim.keymap.set("n", "<Tab>", function() bufferline.cycle(1) end)
vim.keymap.set("n", "<leader><S-Right>", function() bufferline.move(1) end)
vim.keymap.set("n", "<leader><S-Left>", function() bufferline.move(-1) end)
vim.keymap.set("n", "<leader>Q", function() bufferline.close_others() end)
