return {
  "chrisgrieser/nvim-origami",
  event = "VeryLazy",
  main = "origami",
  opts = {},
  init = function()
    vim.opt.foldlevel = 99
    vim.opt.foldlevelstart = 99
  end,
}
