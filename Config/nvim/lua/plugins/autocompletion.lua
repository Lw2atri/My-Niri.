return {
  "hrsh7th/nvim-cmp",
  lazy = true,
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = {
    "rafamadriz/friendly-snippets",
    "saadparwaiz1/cmp_luasnip",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-cmdline",
    "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip",
  },
  
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")
    require("luasnip.loaders.from_vscode").lazy_load()
  cmp.setup({
    snippet = {
      expand = function(args)
        luasnip.lsp_expand(args.body)
      end,
    },

    completion = {
        autocomplete = false,
    },

    window = {
      completion = {
        border = "rounded",
        max_width = 50,
        max_height = 24,
      },

      documentation = {
        border = "rounded",
        max_width = 94,
        max_height = 41,
      },
    },

    mapping = cmp.mapping.preset.insert({
      ["<C-s>"] = cmp.mapping.select_next_item(),
      ["<C-w>"] = cmp.mapping.select_prev_item(),
      ["<Space>"] = function(fallback)
        if cmp.visible() then
          cmp.confirm({ select = true})  
          cmp.abort()
        else
          fallback()  
        end
      end,
      ["<C-Space>"] = function()
        if cmp.visible() then
          cmp.abort()
        else
          cmp.complete()
        end
     end,    
    }),

    sources = cmp.config.sources({
      { name = "nvim_lsp" },
      { name = "luasnip" },
      { name = "path" },
    }),
  })

  cmp.setup.cmdline("/", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = "buffer" },
    },
  })

  cmp.setup.cmdline(":", {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = "path" },
    }, {
      {
        name = "cmdline",
        option = {
          ignore_cmds = { "Man", "!" },
        },
      },
    }),
  })
  end,
}
