return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  init = function()
    -- tree-sitter-al is not in nvim-treesitter's registry, so register it
    -- ourselves. Both :TSInstall and :TSUpdate fire User TSUpdate, which is
    -- when the fresh parser table is loaded.
    vim.api.nvim_create_autocmd('User', {
      pattern = 'TSUpdate',
      callback = function()
        require('nvim-treesitter.parsers').al = {
          install_info = {
            url = 'https://github.com/SShadowS/tree-sitter-al',
            revision = '431b9615efb58dfa2e3d8b14f05b9f75365bfbdc',
            queries = 'queries',
          },
        }
      end,
    })
  end,
  config = function()
    -- ALNvim already sets filetype=al for *.al/*.dal; keep this here so
    -- treesitter still works without that plugin.
    vim.filetype.add({ extension = { al = 'al', dal = 'al' } })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'al',
      callback = function()
        -- No-op until the parser is installed (:TSInstall al).
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
