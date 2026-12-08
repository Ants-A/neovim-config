vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "
vim.opt.clipboard = "unnamedplus"
vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit insert mode with jj" })
vim.cmd([[cnoreabbrev <expr> q (getcmdtype() == ':' && getcmdline() == 'q') ? 'q!' : 'q']])

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.relativenumber = true
vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require("configs.theme")
require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)

-- Lsp
vim.lsp.config("qmlls", {
  cmd = { "qmlls" },
  filetypes = { "qml", "qmljs" },
  root_markers = { ".git" },
  on_attach = function(client, bufnr)
    vim.lsp.semantic_tokens.enable(false, { bufnr = bufnr, client_id = client.id })
  end,
})
vim.lsp.enable("qmlls")
vim.diagnostic.config({ virtual_text = false })
