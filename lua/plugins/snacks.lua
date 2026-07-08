return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            -- 关掉文件树自动刷新，避免递归监听导致 EMFILE: too many open files
            -- 改动文件后手动按 R 刷新即可
            watch = false,
          },
        },
        -- 排除产生大量目录的路径
        exclude = {
          "3rdparty",
          ".git",
          "build",
          "node_modules",
          "*.so",
        },
      },
    },
  },
}
