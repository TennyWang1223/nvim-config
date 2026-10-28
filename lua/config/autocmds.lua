-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.filetype.add({
  extension = {
    cuh = "cpp",
    cu  = "cpp",
    hip = "cpp",
  },
})

-- C/C++/CUDA 的实时缩进：treesitter indent 已在 plugins/cpp-indent.lua 关掉，
-- 这里回到 cindent，并按项目 .clang-format 设 4 空格宽度与括号风格。
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "cuda" },
  callback = function()
    vim.bo.expandtab   = true
    vim.bo.shiftwidth  = 4
    vim.bo.tabstop     = 4
    vim.bo.softtabstop = 4
    vim.bo.cindent     = true
    -- g0: public:/private: 不额外缩进  N-s: namespace 内不缩进
    -- :0/l1: case 标签不缩进、case 体对齐  t0: 函数返回类型不缩进  (0: 续行对齐左括号
    vim.bo.cinoptions = "g0,N-s,:0,l1,t0,(0"
  end,
})
