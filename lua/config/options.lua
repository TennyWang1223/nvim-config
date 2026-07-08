-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Treat AMD HIP files as C++ (HIP is a C++ superset)
vim.filetype.add({
  extension = {
    hip = "cpp",
  },
})

-- Use the cpp treesitter parser for hip files (precise highlighting)
vim.treesitter.language.register("cpp", "hip")
