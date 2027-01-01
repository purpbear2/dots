return {
  "catgoose/nvim-colorizer.lua",
  config = function()
    require("colorizer").setup({
      filetypes = { "*" },

      -- Optional: Exclude certain filetypes
      -- exclude_filetypes = { "markdown", "vim" },

      -- Color format options
      RGB = true,
      RRGGBB = true,
      RRGGBBAA = true,
      AARRGGBB = true,
      names = true,
      rgb_fn = true,
      hsl_fn = true,
      css = true,
      css_fn = true,
      tailwind = true,
    })
  end,
}
