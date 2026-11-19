vim.lsp.enable("copilot")

vim.schedule(function()
  vim.lsp.inline_completion.enable()
end)

local status = {} ---@type table<number, "ok" | "error" | "pending">
vim.lsp.config("copilot", {
  handlers = {
    didChangeStatus = function(err, res, ctx)
      if err then
        return
      end

      status[ctx.client_id] = res.kind ~= "Normal" and "error" or res.busy and "pending" or "ok"
      if res.kind == "Error" then
        vim.notify("Please use `:LspCopilotSignIn` to sign in to Copilot")
      end
    end,
  },
})

return {
  {
    { name = "mason", override = true },
    opts = {
      ensure_installed = { "copilot-language-server" }
    }
  }
}
