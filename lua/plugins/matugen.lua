return {
  {
    "nerd-cat/matugen.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      palette_path = "~/.cache/matugen/nvim-colors.json",
      custom_templates = vim.fn.stdpath("config") .. "/matugen-templates",
    },
  },
  {
    "nvim-tree/nvim-tree.lua",
    config = function(_, opts)
      require("nvim-tree").setup(opts)
      -- NvChad loads Base46 highlights when the tree first opens.
      if vim.g.colors_name == "matugen" then
        vim.cmd.colorscheme("matugen")
      end
    end,
  },
}
