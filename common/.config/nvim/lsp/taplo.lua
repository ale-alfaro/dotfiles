-- Opt in to SchemaStore filename associations with `vim.g.taplo_schemastore = true`
-- (init.lua or a project .nvim.lua), then `:lsp restart taplo`.

-- SchemaStore fileMatch globs -> regexes taplo matches against the file:// URL
local function glob_to_regex(glob)
    local re = glob:gsub(
        '^%*%*/',
        ''
    ) -- leading **/ is covered by the '/' anchor below
        :gsub(
            '%.',
            '\\.'
        )
        :gsub(
            '%*%*/',
            '\1'
        ) -- placeholder so the next gsub leaves ** alone
        :gsub(
            '%*',
            '[^/]*'
        )
        :gsub(
            '\1',
            '(.*/)?'
        )
    return '/' .. re .. '$'
end

---@type vim.lsp.Config
return {
    cmd = { 'taplo', 'lsp', 'stdio' },
    filetypes = { 'toml', 'mise' },
    root_markers = { '.taplo.toml', 'taplo.toml', 'Cargo.toml', 'pyproject.toml', '.git' },
    settings = {
        evenBetterToml = {
            -- Taplo 0.10 fails to parse the SchemaStore catalog, and it would claim mise.toml anyway
            schema = { catalogs = {}, associations = {} },
        },
    },
    before_init = function(_, config)
        if not vim.g.taplo_schemastore then return end
        local associations = config.settings.evenBetterToml.schema.associations
        for _, s in ipairs(
            require('schemastore').json.schemas { ignore = { 'mise' } }
        ) do
            for _, glob in ipairs(
                s.fileMatch or {}
            ) do
                if glob:match '%.toml$' then associations[glob_to_regex(glob)] = s.url end
            end
        end
    end,
}
