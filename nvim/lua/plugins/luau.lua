return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "luau-lsp")
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          filetypes = { "lua" },
        },
        luau_lsp = {
          enabled = false,
        },
      },
    },
  },
  {
    "lopi-py/luau-lsp.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    ft = { "luau" },
    opts = {
      platform = {
        type = "roblox",
      },
      types = {
        roblox_security_level = "PluginSecurity",
      },
      sourcemap = {
        enabled = true,
        autogenerate = true,
        rojo_project_file = "default.project.json",
        sourcemap_file = "sourcemap.json",
      },
    },
    config = function(_, opts)
      require("luau-lsp").setup(opts)
    end,
  },
}
