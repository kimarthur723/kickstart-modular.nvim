if vim.fn.has 'win32' == 1 then
  vim.g.python3_host_prog = 'C:/Users/ArthurKim/AppData/Local/Python/pythoncore-3.14t-64/python3.14t.exe'
else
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

-- [[ Install `lazy.nvim` plugin manager ]]
require 'lazy-bootstrap'

-- [[ Configure and install plugins ]]
require 'lazy-plugins'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
