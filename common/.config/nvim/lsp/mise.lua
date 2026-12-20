---@type vim.lsp.Config
return {
  cmd = { "mise", "lsp" },
  filetypes = { "mise" },
  root_markers = { "mise.toml", ".mise.toml" },
}
