---@type vim.lsp.Config
return {
  cmd = { 'taplo', 'lsp', 'stdio' },
  filetypes = { 'toml' },
  root_markers = { '.taplo.toml', 'taplo.toml', 'Cargo.toml', 'pyproject.toml', '.git' },
  settings = {
    -- Use the defaults that the VSCode extension uses: https://github.com/tamasfe/taplo/blob/2e01e8cca235aae3d3f6d4415c06fd52e1523934/editors/vscode/package.json
    taplo = {
      configFile = { enabled = false },
    },
  },
  -- before_init = function(_, cfg)
  --   cfg.settings = cfg.settings or {}
  --   cfg.settings.taplo.schemas = require('schemastore').json.load()
  -- end,
}
