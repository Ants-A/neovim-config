return function(c, hl)
  hl("Normal", { fg = c.on_surface })
  hl("NormalNC", { fg = c.on_surface_variant })

  hl("NvimTreeNormal", { fg = c.on_surface })
  hl("NvimTreeNormalNC", { fg = c.on_surface_variant })
  hl("NvimTreeFolderName", { fg = c.primary })
  hl("NvimTreeFolderArrowOpen", { fg = c.primary })
  hl("NvimTreeFolderArrowClosed", { fg = c.outline })
  hl("NvimTreeCursorLine", { link = "CursorLine" })
  hl("NvimTreeGitIgnored", { fg = c.outline })

  local git_colors = {
    Deleted = c.git_deleted,
    Dirty = c.git_modified,
    Ignored = c.outline,
    Merge = c.tertiary,
    New = c.git_added,
    Renamed = c.secondary,
    Staged = c.git_added,
  }
  for state, color in pairs(git_colors) do
    hl("NvimTreeGit" .. state .. "Icon", { fg = color })
  end

  local statusline_colors = {
    St_file = c.on_surface,
    St_gitIcons = c.secondary,
    St_cwd_text = c.on_surface_variant,
    St_pos_text = c.tertiary,
    St_Lsp = c.primary,
    St_LspMsg = c.secondary,
    St_lspError = c.error,
    St_lspWarning = c.tertiary,
    St_lspHints = c.secondary,
    St_lspInfo = c.primary,
  }
  for group, color in pairs(statusline_colors) do
    hl(group, { fg = color, bg = c.surface_container })
  end
  hl("St_file_sep", { link = "StatusLine" })

  local mode_colors = {
    Normal = c.primary,
    Insert = c.secondary,
    Visual = c.tertiary,
    Replace = c.error,
    Terminal = c.secondary,
    NTerminal = c.secondary,
    Command = c.tertiary,
    Confirm = c.primary,
    Select = c.tertiary,
  }
  for mode, color in pairs(mode_colors) do
    hl("St_" .. mode .. "Mode", { fg = c.surface, bg = color, bold = true })
  end
end
