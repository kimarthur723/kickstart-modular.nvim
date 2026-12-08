-- No plugin here uses the Python remote-plugin provider (LSPs don't need it).
vim.g.loaded_python3_provider = 0

if vim.fn.has 'win32' == 0 then vim.fn.setenv('PATH', vim.fn.expand '/opt/homebrew/opt/ruby/bin:$PATH') end

-- [[ Setting options ]]
require 'options'

-- [[ Basic Keymaps ]]
require 'keymaps'

-- [[ Per-project :make setup (machine-local, optional) ]]
pcall(require, 'build')

-- [[ Set up vim.pack ]]
require 'pack'

-- [[ Configure and install plugins ]]
require 'plugins'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
