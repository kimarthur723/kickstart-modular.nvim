-- No plugin here uses the Python remote-plugin provider (LSPs don't need it).
vim.g.loaded_python3_provider = 0

if vim.fn.has 'win32' == 0 then
  vim.fn.setenv('PATH', vim.fn.expand '/opt/homebrew/opt/ruby/bin:$PATH')
end

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
require 'options'

-- [[ Basic Keymaps ]]
require 'keymaps'

-- [[ Per-project :make setup (machine-local, optional) ]]
pcall(require, 'build')

-- [[ Install `lazy.nvim` plugin manager ]]
require 'lazy-bootstrap'

-- [[ Configure and install plugins ]]
require 'lazy-plugins'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
