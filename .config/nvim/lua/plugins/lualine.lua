return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "folke/tokyonight.nvim" },
  config = function()
    require("lualine").setup({
      options = {
        theme = "tokyonight",
      },
      sections = {
        lualine_c = {
          {
            function()
              local path = vim.fn.expand("%:p")
              return path ~= "" and path or "[No Name]"
            end,
          },
        },
      },
    })
  end,
}
