return {
  -- 关掉 treesitter 对 C/C++/CUDA 的实时缩进：它遇到 #pragma 等预处理指令
  -- 会把整块多缩一级、大括号错位。回退到 Vim 自带 cindent（配合 autocmds.lua
  -- 里对这些文件的 4 空格 + cinoptions 设置）。
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      indent = { enable = true, disable = { "c", "cpp", "cuda" } },
    },
  },
}
