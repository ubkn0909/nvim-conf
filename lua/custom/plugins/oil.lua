return {
  'stevearc/oil.nvim',
  -- Optional dependencies
  dependencies = { { 'nvim-mini/mini.icons', opts = {} } },
  -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,

  config = function()
    local oil = require 'oil'
    oil.setup {
      -- default_file_explorer = true,
      buf_options = { buflisted = false, bufhidden = 'hide' },
      win_options = {
        wrap = false,
        spell = false,
        list = false,
        foldcolumn = '0',
      },
      delete_to_trash = false,
      prompt_save_on_select_new_entry = true,
      constrain_cursor = 'name',
      keymaps = {
        ['?'] = 'actions.show_help',
        ['<CR>'] = 'actions.select',
        ['<C-C>'] = oil.discard_all_changes,
        ['-'] = 'actions.parent', -- dash
        ['_'] = 'actions.open_cwd', -- underscore
        ['cd'] = 'actions.cd', -- change wd to current buffer dir
        ['<C-Home>'] = 'gg',
        ['<C-End>'] = 'G',
        ['='] = function()
          if vim.g.oil_size_column == 1 then
            oil.set_columns {}
            vim.g.oil_size_column = 0
          else
            oil.set_columns { 'size' }
            vim.g.oil_size_column = 1
          end
        end,
        ['Y'] = 'actions.yank_entry',
      },
      natural_order = false,
      use_default_keymaps = false,
      view_options = { show_hidden = true },
    }
    vim.keymap.set({ 'n' }, '<leader>er', oil.open)
  end,
}
