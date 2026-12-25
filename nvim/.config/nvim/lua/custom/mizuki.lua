-- lua/custom/mizuki.lua — Mizuki colorscheme (Akiyama Mizuki palette).
-- Supports both Dark Niigo Night ('dark') and Pale Lace ('light') variants.
-- Syncs automatically with `vim.o.background` (Neovim 0.10+ OSC 11 detection
-- or `:set bg=light|dark`) and exposes :MizukiLight / :MizukiDark / :MizukiToggle.
local M = {}

M.palettes = {
  dark = {
    bg          = '#1E1B26', -- Niigo Night: background
    night       = '#1E1B26', -- alias for backwards compatibility
    surface     = '#2A2433', -- Surface: statusline, popups, cursorline
    overlay     = '#3A3344', -- Overlay: borders, separators
    visual      = '#4A2E3D', -- Visual selection (ribbon-tinted)
    fg          = '#F4E3EB', -- Pale Lace: foreground
    lace        = '#F4E3EB', -- alias for backwards compatibility
    pink        = '#DDAACC', -- Mizuki Pink: official image color, primary accent
    hair        = '#F4A9C6', -- Hair Pink: bright accent (strings, keywords, search)
    ribbon      = '#8E3B5C', -- Deep Ribbon: selections, warnings
    on_accent   = '#1E1B26', -- text on pink/hair highlights
    on_ribbon   = '#F4E3EB', -- text on ribbon highlights
    gray        = '#A2A6BD', -- Uniform Gray: comments, inactive
    dim         = '#6B7089', -- Dim Gray: line numbers, whitespace
    green       = '#A8CFA0', -- ok / added
    red         = '#E56B7F', -- error / deleted
    gold        = '#E3C07F', -- warn / numbers
    ice         = '#9AB5D6', -- info / types
    diff_add    = '#2A3A2E',
    diff_delete = '#3A2A30',
    diff_change = '#2E2A3A',
  },
  light = {
    bg          = '#FAF3F7', -- Pale Lace: soft blush background
    surface     = '#F0E4EC', -- Surface: statusline, popups, cursorline
    overlay     = '#DFCDD9', -- Overlay: borders, separators
    visual      = '#E8C4D8', -- Visual selection (ribbon-tinted)
    fg          = '#2A1F2D', -- Deep Niigo Ink: high-contrast foreground
    pink        = '#8E3B5C', -- Deep Ribbon: primary accent (functions, tags)
    hair        = '#B03A6B', -- Berry Rose: deepened Hair Pink (strings, keywords)
    ribbon      = '#742A48', -- Deeper Ribbon: selections, PmenuSel, Todo
    on_accent   = '#FAF3F7', -- text on pink/hair highlights
    on_ribbon   = '#FAF3F7', -- text on ribbon highlights
    gray        = '#6C6378', -- Deepened Uniform Gray: comments, inactive
    dim         = '#9A8FA6', -- Dim Gray: line numbers, whitespace
    green       = '#2F7A4D', -- ok / added
    red         = '#C23552', -- error / deleted
    gold        = '#9E6B1E', -- warn / numbers
    ice         = '#3A6496', -- info / types
    diff_add    = '#DCEEE2',
    diff_delete = '#F5DCE2',
    diff_change = '#E8E0F0',
  },
}

M.palette = M.palettes.dark

local applying = false

function M.apply(variant)
  if applying then
    return
  end
  applying = true

  local target = variant
  if target ~= 'light' and target ~= 'dark' then
    target = (vim.o.background == 'light') and 'light' or 'dark'
  end

  if vim.o.background ~= target then
    vim.o.background = target
  end

  vim.cmd('hi clear')
  if vim.fn.exists('syntax_on') == 1 then
    vim.cmd('syntax reset')
  end
  vim.g.colors_name = 'mizuki'

  local c = M.palettes[target]
  M.palette = c

  local set = vim.api.nvim_set_hl
  local h = {
    -- base
    Normal = { fg = c.fg, bg = c.bg },
    NormalFloat = { fg = c.fg, bg = c.surface },
    FloatBorder = { fg = c.overlay, bg = c.surface },
    CursorLine = { bg = c.surface },
    CursorColumn = { bg = c.surface },
    ColorColumn = { bg = c.surface },
    LineNr = { fg = c.dim },
    CursorLineNr = { fg = c.hair, bold = true },
    SignColumn = { fg = c.gray, bg = c.bg },
    Folded = { fg = c.gray, bg = c.surface },
    FoldColumn = { fg = c.dim, bg = c.bg },
    NonText = { fg = c.dim },
    Whitespace = { fg = c.dim },
    SpecialKey = { fg = c.dim },
    MatchParen = { bg = c.overlay, bold = true },
    Visual = { bg = c.visual },
    Search = { fg = c.on_accent, bg = c.hair, bold = true },
    IncSearch = { fg = c.on_accent, bg = c.pink, bold = true },
    CurSearch = { link = 'IncSearch' },
    Pmenu = { fg = c.fg, bg = c.surface },
    PmenuSel = { fg = c.on_ribbon, bg = c.ribbon, bold = true },
    PmenuSbar = { bg = c.overlay },
    PmenuThumb = { bg = c.gray },
    WildMenu = { link = 'PmenuSel' },
    StatusLine = { fg = c.fg, bg = c.surface },
    StatusLineNC = { fg = c.gray, bg = c.bg },
    WinSeparator = { fg = c.overlay },
    TabLine = { fg = c.gray, bg = c.bg },
    TabLineFill = { bg = c.bg },
    TabLineSel = { fg = c.hair, bg = c.surface, bold = true },
    WinBar = { fg = c.pink, bg = c.bg },
    WinBarNC = { fg = c.gray, bg = c.bg },

    -- syntax
    Comment = { fg = c.gray, italic = true },
    Constant = { fg = c.gold },
    String = { fg = c.hair },
    Character = { link = 'String' },
    Number = { fg = c.gold },
    Boolean = { fg = c.gold },
    Float = { link = 'Number' },
    Identifier = { fg = c.fg },
    Function = { fg = c.pink },
    Statement = { fg = c.hair },
    Keyword = { fg = c.hair },
    Conditional = { link = 'Statement' },
    Repeat = { link = 'Statement' },
    Label = { link = 'Statement' },
    Operator = { fg = c.fg },
    Exception = { fg = c.red },
    PreProc = { fg = c.pink },
    Include = { link = 'PreProc' },
    Define = { link = 'PreProc' },
    Macro = { link = 'PreProc' },
    Type = { fg = c.ice },
    StorageClass = { link = 'Type' },
    Structure = { link = 'Type' },
    Typedef = { link = 'Type' },
    Special = { fg = c.gold },
    SpecialChar = { link = 'Special' },
    Delimiter = { fg = c.gray },
    Underlined = { underline = true },
    Bold = { bold = true },
    Italic = { italic = true },
    Todo = { fg = c.on_ribbon, bg = c.ribbon, bold = true },
    Error = { fg = c.red, bold = true },

    -- treesitter (links keep it robust; explicit where it matters)
    ['@variable'] = { fg = c.fg },
    ['@variable.builtin'] = { fg = c.hair },
    ['@function'] = { link = 'Function' },
    ['@function.builtin'] = { fg = c.pink, bold = true },
    ['@keyword'] = { link = 'Keyword' },
    ['@string'] = { link = 'String' },
    ['@number'] = { link = 'Number' },
    ['@boolean'] = { link = 'Boolean' },
    ['@type'] = { link = 'Type' },
    ['@comment'] = { link = 'Comment' },
    ['@operator'] = { link = 'Operator' },
    ['@punctuation.delimiter'] = { link = 'Delimiter' },
    ['@punctuation.bracket'] = { fg = c.gray },
    ['@tag'] = { fg = c.pink },
    ['@tag.attribute'] = { fg = c.hair },
    ['@property'] = { fg = c.fg },

    -- diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.gold },
    DiagnosticInfo = { fg = c.ice },
    DiagnosticHint = { fg = c.gray },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = c.gold },
    DiagnosticUnderlineInfo = { undercurl = true, sp = c.ice },
    DiagnosticUnderlineHint = { undercurl = true, sp = c.gray },
    DiagnosticSignError = { link = 'DiagnosticError' },
    DiagnosticSignWarn = { link = 'DiagnosticWarn' },
    DiagnosticSignInfo = { link = 'DiagnosticInfo' },
    DiagnosticSignHint = { link = 'DiagnosticHint' },
    DiagnosticSignOk = { link = 'DiagnosticOk' },

    -- diff / git (kickstart ships gitsigns)
    DiffAdd = { bg = c.diff_add },
    DiffDelete = { bg = c.diff_delete },
    DiffChange = { bg = c.diff_change },
    DiffText = { bg = c.visual },
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.gold },
    GitSignsDelete = { fg = c.red },

    -- messages / misc
    ModeMsg = { fg = c.pink, bold = true },
    MoreMsg = { fg = c.hair },
    Question = { fg = c.hair },
    WarningMsg = { fg = c.gold },
    ErrorMsg = { fg = c.red, bold = true },
    Directory = { fg = c.pink },
    Title = { fg = c.hair, bold = true },
    SpellBad = { undercurl = true, sp = c.red },
    SpellCap = { undercurl = true, sp = c.gold },
  }
  for group, opts in pairs(h) do
    set(0, group, opts)
  end

  applying = false
end

function M.toggle()
  M.apply((vim.o.background == 'light') and 'dark' or 'light')
end

function M.setup(opts)
  opts = opts or {}

  local group = vim.api.nvim_create_augroup('MizukiBackgroundSync', { clear = true })
  vim.api.nvim_create_autocmd('OptionSet', {
    group = group,
    pattern = 'background',
    callback = function()
      local name = vim.g.colors_name
      if name == 'mizuki' or name == 'mizuki-light' then
        M.apply(vim.o.background)
      end
    end,
  })

  vim.api.nvim_create_user_command('MizukiLight', function()
    M.apply('light')
  end, { desc = 'Switch to Mizuki Light (Pale Lace)' })

  vim.api.nvim_create_user_command('MizukiDark', function()
    M.apply('dark')
  end, { desc = 'Switch to Mizuki Dark (Niigo Night)' })

  vim.api.nvim_create_user_command('MizukiToggle', function()
    M.toggle()
  end, { desc = 'Toggle between Mizuki Light and Dark' })

  M.apply(opts.variant)
end

return M
