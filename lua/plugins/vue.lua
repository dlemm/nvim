return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}

      for _, pkg in ipairs({
        "vtsls",
        "vue-language-server",
      }) do
        if not vim.tbl_contains(opts.ensure_installed, pkg) then
          table.insert(opts.ensure_installed, pkg)
        end
      end
    end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers.ts_ls = { enabled = false }
      opts.servers.tsserver = { enabled = false }
      opts.servers.vue_ls = vim.tbl_deep_extend("force", opts.servers.vue_ls or {}, {
        enabled = true,
      })

      local vtsls = vim.tbl_deep_extend("force", opts.servers.vtsls or {}, {
        enabled = true,
        filetypes = {
          "javascript",
          "javascriptreact",
          "javascript.jsx",
          "typescript",
          "typescriptreact",
          "typescript.tsx",
          "vue",
        },
      })

      local plugins = (((vtsls.settings or {}).vtsls or {}).tsserver or {}).globalPlugins or {}
      local has_vue_plugin = false
      for _, plugin in ipairs(plugins) do
        if plugin.name == "@vue/typescript-plugin" then
          has_vue_plugin = true
          break
        end
      end

      if not has_vue_plugin then
        vtsls.settings = vtsls.settings or {}
        vtsls.settings.vtsls = vtsls.settings.vtsls or {}
        vtsls.settings.vtsls.tsserver = vtsls.settings.vtsls.tsserver or {}
        vtsls.settings.vtsls.tsserver.globalPlugins = plugins
        table.insert(vtsls.settings.vtsls.tsserver.globalPlugins, {
          name = "@vue/typescript-plugin",
          location = LazyVim.get_pkg_path("vue-language-server", "/node_modules/@vue/language-server"),
          languages = { "vue" },
          configNamespace = "typescript",
          enableForWorkspaceTypeScriptVersions = true,
        })
      end

      opts.servers.vtsls = vtsls
    end,
  },
}
