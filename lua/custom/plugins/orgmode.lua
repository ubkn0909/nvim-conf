-- TODO: add oil.nvim
-- 	add harpoon.nvim
-- 	configure to sane settings
return {
  'nvim-orgmode/orgmode',
  event = 'VeryLazy',
  ft = { 'org' },
  config = function()
    -- Setup orgmode
    require('orgmode').setup {
      org_agenda_files = '~/docs/orgfiles/**/*',
      org_default_notes_file = '~/docs/orgfiles/refile.org',
    }

    -- Experimental LSP support
    vim.lsp.enable 'org'
  end,
}
