return {
  'obsidian-nvim/obsidian.nvim',
  version = '*', -- use latest release, remove to use latest commit
  ft = 'markdown',
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false, -- this will be removed in the next major release
    daily_notes = {
      folder = 'journal',
    },
    workspaces = {
      {
        name = 'notes',
        path = '~/notes',
      },
    },

    callbacks = {
      enter_note = function(note)
        local actions = require 'obsidian.actions'
        vim.keymap.set('n', '<leader>;', actions.add_property, { buffer = true, desc = 'Add frontmatter property' })
      end,
    },
  },

  -- config = function()
  --   require('obsidian').setup {
  --     callbacks = {
  --       enter_note = function(note)
  --         local actions = require 'obsidian.actions'
  --         vim.keymap.set('n', '<leader>;', actions.add_property, { buffer = true, desc = 'Add frontmatter property' })
  --
  --         -- vim.keymap.set('n', '<Tab>', function()
  --         --   actions.nav_link 'next'
  --         -- end, { buffer = true, desc = 'Go to next link' })
  --         -- vim.keymap.set('n', '<S-Tab>', function()
  --         --   actions.nav_link 'prev'
  --         -- end, { buffer = true, desc = 'Go to previous link' })
  --       end,
  --     },
  --   }
  -- end,
}
