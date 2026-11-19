vim.lsp.enable("vtsls")
vim.lsp.enable("cssls")

vim.lsp.config("cssls", {
  settings = {
    css = { lint = { unknownAtRules = "ignore" } }
  }
})

return {
  {
    { name = "nvim-treesitter", override = true },
    opts = {
      ensure_installed = { "javascript", "typescript", "tsx", "css" },
    },
  },

  {
    { name = "mason", override = true },
    opts = {
      ensure_installed = { "vtsls", "css-lsp" },
    },
  },
}
