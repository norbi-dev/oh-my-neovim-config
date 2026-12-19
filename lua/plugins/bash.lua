-- LazyVim has no bash extra: core already gives treesitter and shfmt, this adds the LSP and its linter.
return {
  {
    "neovim/nvim-lspconfig",
    optional = true,
    opts = { servers = { bashls = {} } },
  },
  {
    "mason-org/mason.nvim",
    optional = true,
    opts = { ensure_installed = { "shellcheck" } },
  },
}
