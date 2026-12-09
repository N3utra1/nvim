return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        virt_text = false, -- show blame in statusline only, not inline
        delay = 300,
      },
      current_line_blame_formatter = "<author>, <author_time:%R>",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_c, {
        function() return vim.b.gitsigns_blame_line or "" end,
      })
    end,
  },
}
