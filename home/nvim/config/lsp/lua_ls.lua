return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = { ".git", ".luarc.json", "stylua.toml", ".stylua.toml" },

  -- Pass down your capabilities table if you defined it globally
  capabilities = _G.capabilities or vim.lsp.protocol.make_client_capabilities(),

  settings = {
    Lua = {
      format = {
        enable = true,
        -- Pass explicit code layout instructions natively to StyLua via lua_ls
        defaultConfig = {
          indent_style = "space",
          indent_size = "2",
        }
      },
      completion = {
        callSnippet = "Replace",
      },
      runtime = {
        version = "LuaJIT",
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          unpack(vim.api.nvim_get_runtime_file("lua", true)),
        },
      },
    },
  },
}
