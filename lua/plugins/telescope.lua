return {
  {
    'git@github.com:nvim-telescope/telescope.nvim.git',
    version = '*',
    dependencies = {
      'git@github.com:nvim-lua/plenary.nvim.git',
      { 'git@github.com:nvim-telescope/telescope-fzf-native.nvim.git', build = 'make' },
    },
    config = function()
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope 查找文件' })
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope 实时搜索' })
      vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope 缓冲区' })
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope 帮助标签' })
    end,
  },
}
