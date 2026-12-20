vim.opt_local.statuscolumn = "%{%v:lua.require'custom.dir'.directory()%}"
vim.opt_local.foldcolumn = "0"
vim.opt_local.bufhidden = "delete"
vim.keymap.set(
    'n',
    's',
    function() require('nvim.dir')._open_entry('split') end,
    { buf = vim.api.nvim_get_current_buf() }
)
vim.keymap.set(
    'n',
    'v',
    function() require('nvim.dir')._open_entry('vsplit') end,
    { buf = vim.api.nvim_get_current_buf() }
)
