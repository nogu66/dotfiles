-- telescope.lua

return {
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    config = function()
      local telescope = require('telescope')
      local builtin = require('telescope.builtin')

      -- Telescopeの基本設定
      telescope.setup({
        defaults = {
          -- プレビューウィンドウの設定
          layout_strategy = 'horizontal',
          layout_config = {
            horizontal = {
              preview_width = 0.55,
            },
          },
          -- 検索時の設定
          mappings = {
            i = {
              ['<C-u>'] = false,
              ['<C-d>'] = false,
            },
          },
        },
        pickers = {
          find_files = {
            theme = "dropdown",
          }
        },
      })

      -- キーマッピング
      -- ファイル検索
      vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope: Find files' })
      -- Git管理されているファイルの検索
      vim.keymap.set('n', '<leader>fg', builtin.git_files, { desc = 'Telescope: Git files' })
      -- テキスト検索（grep）
      vim.keymap.set('n', '<leader>fs', builtin.live_grep, { desc = 'Telescope: Live grep' })
      -- バッファ一覧
      vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope: Buffers' })
      -- ヘルプタグ検索
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope: Help tags' })
      -- 最近使用したファイル
      vim.keymap.set('n', '<leader>fr', builtin.oldfiles, { desc = 'Telescope: Recent files' })
      -- カレントバッファ内を検索
      vim.keymap.set('n', '<leader>fc', builtin.current_buffer_fuzzy_find, { desc = 'Telescope: Search in current buffer' })
    end,
  },
}
