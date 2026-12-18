return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        hidden = true, -- show dotfiles in <Space>ff and <Space>sg
        ignored = true, -- show gitignored files in <Space>ff and <Space>sg
        sources = {
          explorer = {
            hidden = true, -- show dotfiles in <Space>e
            ignored = true, -- show gitignored files in <Space>e
          },
        },
      },
    },
  },
}
