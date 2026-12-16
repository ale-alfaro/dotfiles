require 'extras.snippets'
---@type blink.cmp.Config
local conf = {
    enabled = function() return true end,
    keymap = {

        ['<Up>'] = {},
        ['<Down>'] = {},
        ['<C-space>'] = {},
        ['<M-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
        ['<C-j>'] = {
            function(cmp)
                return cmp.show { providers = { 'snippets' } }
            end,
        },

        ['<Tab>'] = {
            function(cmp)
                if cmp.snippet_active() then
                    return cmp.accept()
                else
                    return cmp.select_and_accept()
                end
            end,
            'snippet_forward',
            'fallback',
        },
        ['<S-Tab>'] = { 'snippet_backward', 'fallback' },
    },
    completion = {
        -- 'prefix' will fuzzy match on the text before the cursor
      -- 'full' will fuzzy match on the text before _and_ after the cursor
      -- example: 'foo_|_bar' will match 'foo_' for 'prefix' and 'foo__bar' for 'full'
        keyword = { range = 'full' },
        -- 'prefix' will fuzzy match on the text
    }, -- completion
    cmdline = { enabled = true },
    fuzzy = {
        implementation = 'prefer_rust',
        sorts = {
            'score',     -- Primary sort: by fuzzy matching score
            'sort_text', -- Secondary sort: by sortText field if scores are equal
            'label',     -- Tertiary sort: by label if still tied
        },
    },
    sources = {
        -- Remove 'buffer' if you don't want text completions, by default it's only enabled when LSP returns no items
        default = { 'lsp', 'path', 'snippets', 'buffer' },
    },

    -- Use a preset for snippets, check the snippets documentation for more information
    snippets = { preset = 'mini_snippets' },

    -- Experimental signature help support
    signature = { enabled = true },
}
local blink = require(
    'blink.cmp'
)
blink.setup(
    conf
)
vim.cmd [[
let g:llama_config.keymap_fim_trigger     = "<leader>llf"
let g:llama_config.keymap_fim_accept_full = "<Tab>"
let g:llama_config.keymap_fim_accept_line = "<S-Tab>"
let g:llama_config.keymap_fim_accept_word = "<leader>ll]"
]]
