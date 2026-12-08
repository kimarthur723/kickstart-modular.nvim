-- [[ Colorscheme ]] (replaces kickstart's tokyonight)
vim.pack.add { 'https://github.com/neanias/everforest-nvim' }
local everforest = require 'everforest'
everforest.setup {
  background = 'hard',
  italics = true,
  transparent_background_level = 2,
}
everforest.load()

-- vim: ts=2 sts=2 sw=2 et
