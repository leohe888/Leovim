return {
  -- mason.nvim: 用于安装和管理 LSP 服务器
  {
    "git@github.com:williamboman/mason.nvim.git",
    opts = {},
  },

  -- mason-lspconfig.nvim: 桥接 mason.nvim 和 nvim-lspconfig
  {
    "git@github.com:williamboman/mason-lspconfig.nvim.git",
    opts = {
      ensure_installed = {
        "lua_ls",    -- Lua 语言服务器
        "clangd",    -- C/C++ 语言服务器
      },
      automatic_installation = true,
    },
  },

  -- nvim-lspconfig: LSP 配置的核心
  {
    "git@github.com:neovim/nvim-lspconfig.git",
    config = function()
      -- 在此处添加或覆盖特定 LSP 服务器的配置
      -- vim.lsp.enable("lua_ls")
    end,
  },
}
