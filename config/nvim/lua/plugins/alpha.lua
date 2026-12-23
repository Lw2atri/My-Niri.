return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VimEnter",
  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    vim.api.nvim_set_hl(0, "AlphaHeader", {
      fg = "#e1e1e1",
    })

    dashboard.section.header.val = {
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      [[                                                         ]],
      -- [[                 ██████╗ ██████╗ ██╗   ██╗               ]],
      -- [[                ██╔═══██╗██╔══██╗██║   ██║               ]],
      -- [[                ██║   ██║██████╔╝██║   ██║               ]],
      -- [[                ██║   ██║██╔══██╗╚██╗ ██╔╝               ]],
      -- [[                ╚██████╔╝██║  ██║ ╚████╔╝                ]],
      -- [[                 ╚═════╝ ╚═╝  ╚═╝  ╚═══╝                 ]],
      [[                                                         ]],
--      [[                    k i m - d o k j a                    ]],
      [[                                                         ]],
      [[  ██╗     ██╗    ██╗██████╗  █████╗ ████████╗██████╗ ██╗ ]],
      [[  ██║     ██║    ██║╚════██╗██╔══██╗╚══██╔══╝██╔══██╗██║ ]],
      [[  ██║     ██║ █╗ ██║ █████╔╝███████║   ██║   ██████╔╝██║ ]],
      [[  ██║     ██║███╗██║██╔═══╝ ██╔══██║   ██║   ██╔══██╗██║ ]],
      [[  ███████╗╚███╔███╔╝███████╗██║  ██║   ██║   ██║  ██║██║ ]],
      [[  ╚══════╝ ╚══╝╚══╝ ╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝ ]],
      [[                                                         ]],
      [[                      l w 2 a t r i                      ]],
    }

    dashboard.section.buttons.val = {
      -- dashboard.button("n", "  New file", ":ene <BAR> startinsert <CR>"),
      -- dashboard.button("f", "󰍉  Find file", ":lua require('fzf-lua').files() <CR>"),
      -- dashboard.button("r", "󰯂  Recent files", ":lua require('fzf-lua').oldfiles() <CR>"),
      -- dashboard.button("p", "  Plugins", ":Lazy<CR>"),
      -- dashboard.button("m", "  Mason", ":Mason<CR>"),
      -- dashboard.button("q", "󰅙  Quit", ":q!<CR>"),
    }

    dashboard.section.footer.val = function()
      return vim.g.startup_time_ms or ""
    end

    dashboard.section.header.opts.hl = "AlphaHeader"
    dashboard.section.buttons.opts.hl = "Keyword"
    dashboard.opts.opts.noautocmd = true

    alpha.setup(dashboard.opts)
  end,
}
