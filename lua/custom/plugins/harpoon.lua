vim.pack.add {
  'https://github.com/nvim-lua/plenary.nvim',
  { src = 'https://github.com/theprimeagen/harpoon', version = 'harpoon2' },
}
local harpoon = require 'harpoon'
harpoon:setup()

vim.keymap.set('n', '<leader>ha', function() harpoon:list():add() end, { desc = 'harpoon file' })
vim.keymap.set('n', '<leader>hl', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = 'harpoon quick menu' })
for i = 1, 5 do
  vim.keymap.set('n', '<leader>h' .. i, function() harpoon:list():select(i) end, { desc = 'harpoon to file ' .. i })
end

-- vim: ts=2 sts=2 sw=2 et
