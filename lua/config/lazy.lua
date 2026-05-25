-- 引导加载 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "无法克隆 lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\n按任意键退出..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- 确保在加载 lazy.nvim 之前设置 `mapleader` 和 `maplocalleader`
-- 这样映射关系才能正确生效。
-- 这也是设置其他选项（vim.opt）的好地方
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- 行号（二者同时开启时，当前行显示绝对行号，其他行显示相对行号）
vim.opt.number = true           -- 绝对行号
vim.opt.relativenumber = true   -- 相对行号

-- 缩进
vim.opt.tabstop = 4         -- tab 显示宽度
vim.opt.shiftwidth = 4      -- 使用 << 或 >> 进行缩进时移动的空格数
vim.opt.softtabstop = 4     -- 按下 tab 时，插入的空格数（通常与 tabstop 相同，以获得一致的体验）
vim.opt.expandtab = true    -- 将输入的 tab 自动转换为相应数量的空格

-- 鼠标
vim.opt.mouse:append("a")   -- 所有模式均启用鼠标

-- 配置 lazy.nvim
require("lazy").setup({
  spec = {
    -- 导入你的插件
    { import = "plugins" },
  },
  -- 在这里配置其他设置。更多细节请参阅文档。
  -- 安装插件时使用的配色方案
  install = { colorscheme = { "habamax" } },
  -- 自动检查插件更新
  checker = { enabled = true },
})
