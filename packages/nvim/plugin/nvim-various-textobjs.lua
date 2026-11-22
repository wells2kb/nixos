vim.pack.add({ "https://github.com/chrisgrieser/nvim-various-textobjs" })

textobjs = require("various-textobjs")

textobjs.setup({
  useDefaultKeymaps = true,
  disabledKeymaps = {"r", "aS", "iS", "a_", "i_", "al", "il"}
})

vim.keymap.set({ "o", "x" }, "a_", function() textobjs.subword("outer") end)
vim.keymap.set({ "o", "x" }, "i_", function() textobjs.subword("inner") end)
vim.keymap.set({ "o", "x" }, "a-", function() textobjs.subword("outer") end)
vim.keymap.set({ "o", "x" }, "i-", function() textobjs.subword("inner") end)
vim.keymap.set({ "o", "x" }, "al", function() textobjs.lineCharacterwise("outer") end)
vim.keymap.set({ "o", "x" }, "il", function() textobjs.lineCharacterwise("inner") end)
