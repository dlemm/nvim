return {
  "folke/tokyonight.nvim",
  opts = {
    on_highlights = function(hl, c)
      hl.DiagnosticUnnecessary = {
        fg = c.info,
        italic = true,
      }
      hl.LineNrAbove = {
        fg = c.magenta,
      }

      hl.LineNrBelow = {
        fg = c.magenta,
      }

      hl.CursorLineNr = {
        fg = c.orange,
        bold = true,
      }
    end,
  },
}
