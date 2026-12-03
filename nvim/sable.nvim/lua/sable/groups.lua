local blend = require("sable.util").blend

local M = {}

function M.get(c, o)
  local bg = o.transparent and c.none or c.bg
  local sidebar = o.transparent and c.none or (o.sidebar_bg and c.bg_dark or c.bg)
  local float = o.transparent and c.none or c.bg_float
  local bold = o.bold
  local it_c = o.italics.comments
  local it_k = o.italics.keywords
  local it_p = o.italics.parameters

  local function soft(color, a)
    return blend(color, c.bg, a or 0.12)
  end

  local hl = {}

  ---------------------------------------------------------------------------
  -- Editor UI
  ---------------------------------------------------------------------------
  hl.Normal = { fg = c.fg, bg = bg }
  hl.NormalNC = { fg = c.fg, bg = o.dim_inactive and c.bg_dark or bg }
  hl.NormalFloat = { fg = c.fg, bg = float }
  hl.FloatBorder = { fg = c.border_strong, bg = float }
  hl.FloatTitle = { fg = c.fg, bg = float, bold = bold }
  hl.FloatFooter = { fg = c.fg_muted, bg = float }
  hl.NormalSB = { fg = c.fg_dim, bg = sidebar }
  hl.WinSeparator = { fg = c.border, bg = c.none }
  hl.VertSplit = "WinSeparator"
  hl.WinBar = { fg = c.fg_dim, bg = bg }
  hl.WinBarNC = { fg = c.fg_muted, bg = bg }

  hl.Cursor = { fg = c.bg, bg = c.fg }
  hl.lCursor = "Cursor"
  hl.CursorIM = "Cursor"
  hl.TermCursor = "Cursor"
  hl.CursorLine = { bg = c.bg_highlight }
  hl.CursorColumn = { bg = c.bg_highlight }
  hl.ColorColumn = { bg = c.bg_highlight }
  hl.CursorLineNr = { fg = c.fg, bold = bold }
  hl.LineNr = { fg = c.line_nr }
  hl.LineNrAbove = "LineNr"
  hl.LineNrBelow = "LineNr"
  hl.SignColumn = { fg = c.line_nr, bg = c.none }
  hl.CursorLineSign = { bg = c.bg_highlight }
  hl.FoldColumn = { fg = c.line_nr, bg = c.none }
  hl.CursorLineFold = "CursorLineSign"
  hl.Folded = { fg = c.fg_muted, bg = c.bg_highlight }

  hl.Visual = { bg = c.bg_visual }
  hl.VisualNOS = "Visual"
  hl.Search = { fg = c.fg, bg = c.bg_search }
  hl.IncSearch = { fg = c.bg, bg = c.blue, bold = bold }
  hl.CurSearch = "IncSearch"
  hl.Substitute = { fg = c.bg, bg = c.pink }
  hl.MatchParen = { fg = c.fg, bg = c.border_strong, bold = bold }

  hl.Pmenu = { fg = c.fg_dim, bg = c.bg_float }
  hl.PmenuSel = { fg = c.fg, bg = c.bg_popup_sel, bold = bold }
  hl.PmenuSbar = { bg = c.bg_float }
  hl.PmenuThumb = { bg = c.border_strong }
  hl.PmenuKind = { fg = c.purple, bg = c.bg_float }
  hl.PmenuKindSel = { fg = c.purple, bg = c.bg_popup_sel }
  hl.PmenuExtra = { fg = c.fg_muted, bg = c.bg_float }
  hl.PmenuExtraSel = { fg = c.fg_muted, bg = c.bg_popup_sel }
  hl.PmenuMatch = { fg = c.blue, bold = bold }
  hl.PmenuMatchSel = { fg = c.blue, bold = bold }
  hl.WildMenu = "PmenuSel"

  hl.StatusLine = { fg = c.fg_dim, bg = c.bg_dark }
  hl.StatusLineNC = { fg = c.fg_muted, bg = c.bg_dark }
  hl.TabLine = { fg = c.fg_muted, bg = c.bg_dark }
  hl.TabLineFill = { bg = c.bg_dark }
  hl.TabLineSel = { fg = c.fg, bg = c.bg, bold = bold }

  hl.NonText = { fg = c.nontext }
  hl.EndOfBuffer = { fg = c.bg }
  hl.Whitespace = { fg = c.nontext }
  hl.SpecialKey = { fg = c.nontext }
  hl.Conceal = { fg = c.fg_muted }
  hl.Directory = { fg = c.blue }
  hl.Title = { fg = c.fg, bold = bold }
  hl.Question = { fg = c.blue }
  hl.MoreMsg = { fg = c.blue }
  hl.ModeMsg = { fg = c.fg_dim, bold = bold }
  hl.MsgArea = { fg = c.fg_dim }
  hl.ErrorMsg = { fg = c.red }
  hl.WarningMsg = { fg = c.amber }
  hl.QuickFixLine = { bg = c.bg_visual, bold = bold }
  hl.qfLineNr = { fg = c.fg_muted }
  hl.qfFileName = { fg = c.blue }

  hl.SpellBad = { sp = c.red, undercurl = true }
  hl.SpellCap = { sp = c.amber, undercurl = true }
  hl.SpellLocal = { sp = c.teal, undercurl = true }
  hl.SpellRare = { sp = c.purple, undercurl = true }

  hl.DiffAdd = { bg = soft(c.git_add, 0.16) }
  hl.DiffChange = { bg = soft(c.git_change, 0.10) }
  hl.DiffDelete = { bg = soft(c.git_delete, 0.16) }
  hl.DiffText = { bg = soft(c.git_change, 0.28) }
  hl.Added = { fg = c.git_add }
  hl.Changed = { fg = c.git_change }
  hl.Removed = { fg = c.git_delete }
  hl.diffAdded = "Added"
  hl.diffChanged = "Changed"
  hl.diffRemoved = "Removed"
  hl.diffFile = { fg = c.blue, bold = bold }
  hl.diffLine = { fg = c.fg_muted }
  hl.diffIndexLine = { fg = c.purple }

  ---------------------------------------------------------------------------
  -- Legacy syntax  (:h group-name)
  ---------------------------------------------------------------------------
  hl.Comment = { fg = c.comment, italic = it_c }
  hl.Constant = { fg = c.blue }
  hl.String = { fg = c.green }
  hl.Character = { fg = c.green }
  hl.Number = { fg = c.blue }
  hl.Float = "Number"
  hl.Boolean = { fg = c.blue }
  hl.Identifier = { fg = c.fg }
  hl.Function = { fg = c.purple }
  hl.Statement = { fg = c.pink, italic = it_k }
  hl.Conditional = { fg = c.pink, italic = it_k }
  hl.Repeat = { fg = c.pink, italic = it_k }
  hl.Label = { fg = c.pink }
  hl.Operator = { fg = c.fg_dim }
  hl.Keyword = { fg = c.pink, italic = it_k }
  hl.Exception = { fg = c.pink }
  hl.PreProc = { fg = c.pink }
  hl.Include = { fg = c.pink }
  hl.Define = { fg = c.pink }
  hl.Macro = { fg = c.amber }
  hl.PreCondit = { fg = c.pink }
  hl.Type = { fg = c.teal }
  hl.StorageClass = { fg = c.pink }
  hl.Structure = { fg = c.teal }
  hl.Typedef = { fg = c.teal }
  hl.Special = { fg = c.amber }
  hl.SpecialChar = { fg = c.amber }
  hl.Tag = { fg = c.blue }
  hl.Delimiter = { fg = c.fg_muted }
  hl.SpecialComment = { fg = c.fg_dim, italic = it_c }
  hl.Debug = { fg = c.amber }
  hl.Underlined = { underline = true }
  hl.Bold = { bold = true }
  hl.Italic = { italic = true }
  hl.Ignore = { fg = c.fg_muted }
  hl.Error = { fg = c.red }
  hl.Todo = { fg = c.bg, bg = c.amber, bold = true }

  ---------------------------------------------------------------------------
  -- Treesitter
  ---------------------------------------------------------------------------
  hl["@variable"] = { fg = c.fg }
  hl["@variable.builtin"] = { fg = c.blue, italic = true }
  hl["@variable.parameter"] = { fg = c.amber, italic = it_p }
  hl["@variable.parameter.builtin"] = { fg = c.amber, italic = true }
  hl["@variable.member"] = { fg = c.fg }

  hl["@constant"] = "Constant"
  hl["@constant.builtin"] = { fg = c.blue, bold = bold }
  hl["@constant.macro"] = "Macro"

  hl["@module"] = { fg = c.teal }
  hl["@module.builtin"] = { fg = c.teal, italic = true }
  hl["@label"] = { fg = c.pink }

  hl["@string"] = "String"
  hl["@string.documentation"] = { fg = c.comment, italic = it_c }
  hl["@string.regexp"] = { fg = c.amber }
  hl["@string.escape"] = { fg = c.pink }
  hl["@string.special"] = { fg = c.amber }
  hl["@string.special.symbol"] = { fg = c.blue }
  hl["@string.special.url"] = { fg = c.blue, underline = true }
  hl["@string.special.path"] = { fg = c.green, underline = true }

  hl["@character"] = "Character"
  hl["@character.special"] = "SpecialChar"
  hl["@boolean"] = "Boolean"
  hl["@number"] = "Number"
  hl["@number.float"] = "Number"

  hl["@type"] = "Type"
  hl["@type.builtin"] = { fg = c.teal, italic = true }
  hl["@type.definition"] = { fg = c.teal }
  hl["@attribute"] = { fg = c.amber }
  hl["@attribute.builtin"] = { fg = c.amber }
  hl["@property"] = { fg = c.fg }

  hl["@function"] = "Function"
  hl["@function.builtin"] = { fg = c.purple, italic = true }
  hl["@function.call"] = { fg = c.purple }
  hl["@function.macro"] = { fg = c.amber }
  hl["@function.method"] = { fg = c.purple }
  hl["@function.method.call"] = { fg = c.purple }
  hl["@constructor"] = { fg = c.teal }
  hl["@operator"] = "Operator"

  hl["@keyword"] = "Keyword"
  hl["@keyword.coroutine"] = { fg = c.pink, italic = it_k }
  hl["@keyword.function"] = { fg = c.pink, italic = it_k }
  hl["@keyword.operator"] = { fg = c.pink }
  hl["@keyword.import"] = { fg = c.pink }
  hl["@keyword.type"] = { fg = c.pink }
  hl["@keyword.modifier"] = { fg = c.pink }
  hl["@keyword.repeat"] = "Repeat"
  hl["@keyword.return"] = { fg = c.pink, italic = it_k }
  hl["@keyword.debug"] = "Debug"
  hl["@keyword.exception"] = "Exception"
  hl["@keyword.conditional"] = "Conditional"
  hl["@keyword.conditional.ternary"] = { fg = c.fg_dim }
  hl["@keyword.directive"] = "PreProc"
  hl["@keyword.directive.define"] = "Define"

  hl["@punctuation.delimiter"] = { fg = c.fg_muted }
  hl["@punctuation.bracket"] = { fg = c.fg_dim }
  hl["@punctuation.special"] = { fg = c.pink }

  hl["@comment"] = "Comment"
  hl["@comment.documentation"] = { fg = c.comment, italic = it_c }
  hl["@comment.error"] = { fg = c.bg, bg = c.red, bold = true }
  hl["@comment.warning"] = { fg = c.bg, bg = c.amber, bold = true }
  hl["@comment.todo"] = { fg = c.bg, bg = c.blue, bold = true }
  hl["@comment.note"] = { fg = c.bg, bg = c.teal, bold = true }

  hl["@markup.strong"] = { bold = true }
  hl["@markup.italic"] = { italic = true }
  hl["@markup.strikethrough"] = { strikethrough = true }
  hl["@markup.underline"] = { underline = true }
  hl["@markup.heading"] = { fg = c.fg, bold = true }
  hl["@markup.heading.1"] = { fg = c.blue, bold = true }
  hl["@markup.heading.2"] = { fg = c.purple, bold = true }
  hl["@markup.heading.3"] = { fg = c.pink, bold = true }
  hl["@markup.heading.4"] = { fg = c.amber, bold = true }
  hl["@markup.heading.5"] = { fg = c.green, bold = true }
  hl["@markup.heading.6"] = { fg = c.teal, bold = true }
  hl["@markup.quote"] = { fg = c.fg_dim, italic = true }
  hl["@markup.math"] = { fg = c.blue }
  hl["@markup.link"] = { fg = c.blue }
  hl["@markup.link.label"] = { fg = c.blue }
  hl["@markup.link.url"] = { fg = c.blue, underline = true }
  hl["@markup.raw"] = { fg = c.green }
  hl["@markup.raw.block"] = { fg = c.fg_dim }
  hl["@markup.list"] = { fg = c.pink }
  hl["@markup.list.checked"] = { fg = c.green }
  hl["@markup.list.unchecked"] = { fg = c.fg_muted }

  hl["@diff.plus"] = "Added"
  hl["@diff.minus"] = "Removed"
  hl["@diff.delta"] = "Changed"

  hl["@tag"] = { fg = c.blue }
  hl["@tag.builtin"] = { fg = c.blue }
  hl["@tag.attribute"] = { fg = c.purple, italic = true }
  hl["@tag.delimiter"] = { fg = c.fg_muted }

  -- language tweaks
  hl["@constructor.lua"] = { fg = c.fg_dim }
  hl["@property.css"] = { fg = c.blue }
  hl["@property.scss"] = { fg = c.blue }
  hl["@type.css"] = { fg = c.pink }
  hl["@property.json"] = { fg = c.blue }
  hl["@property.jsonc"] = { fg = c.blue }
  hl["@property.yaml"] = { fg = c.blue }
  hl["@property.toml"] = { fg = c.blue }
  hl["@type.toml"] = { fg = c.purple, bold = bold }

  ---------------------------------------------------------------------------
  -- LSP
  ---------------------------------------------------------------------------
  hl.LspReferenceText = { bg = c.bg_popup_sel }
  hl.LspReferenceRead = { bg = c.bg_popup_sel }
  hl.LspReferenceWrite = { bg = c.bg_popup_sel, underline = true }
  hl.LspSignatureActiveParameter = { fg = c.amber, bold = true, underline = true }
  hl.LspCodeLens = { fg = c.fg_muted }
  hl.LspCodeLensSeparator = { fg = c.border_strong }
  hl.LspInlayHint = { fg = c.fg_muted, bg = c.bg_highlight, italic = true }
  hl.LspInfoBorder = "FloatBorder"

  hl["@lsp.type.class"] = "@type"
  hl["@lsp.type.comment"] = {}
  hl["@lsp.type.decorator"] = "@attribute"
  hl["@lsp.type.enum"] = "@type"
  hl["@lsp.type.enumMember"] = "@constant"
  hl["@lsp.type.function"] = "@function"
  hl["@lsp.type.interface"] = { fg = c.teal, italic = true }
  hl["@lsp.type.keyword"] = "@keyword"
  hl["@lsp.type.macro"] = "@function.macro"
  hl["@lsp.type.method"] = "@function.method"
  hl["@lsp.type.namespace"] = "@module"
  hl["@lsp.type.parameter"] = "@variable.parameter"
  hl["@lsp.type.property"] = "@property"
  hl["@lsp.type.struct"] = "@type"
  hl["@lsp.type.type"] = "@type"
  hl["@lsp.type.typeParameter"] = { fg = c.teal, italic = true }
  hl["@lsp.type.variable"] = {}
  hl["@lsp.type.builtinType"] = "@type.builtin"
  hl["@lsp.type.selfKeyword"] = "@variable.builtin"
  hl["@lsp.type.unresolvedReference"] = { sp = c.red, undercurl = true }
  hl["@lsp.typemod.function.defaultLibrary"] = "@function.builtin"
  hl["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin"
  hl["@lsp.typemod.variable.readonly"] = "@constant"
  hl["@lsp.typemod.variable.global"] = "@constant"
  hl["@lsp.typemod.keyword.async"] = "@keyword.coroutine"
  hl["@lsp.mod.deprecated"] = { strikethrough = true }

  -- Diagnostics
  local diag = { Error = c.red, Warn = c.amber, Info = c.blue, Hint = c.teal, Ok = c.green }
  for k, col in pairs(diag) do
    hl["Diagnostic" .. k] = { fg = col }
    hl["DiagnosticVirtualText" .. k] = { fg = col, bg = soft(col, 0.10) }
    hl["DiagnosticVirtualLines" .. k] = { fg = col }
    hl["DiagnosticUnderline" .. k] = { sp = col, undercurl = true }
    hl["DiagnosticSign" .. k] = { fg = col }
    hl["DiagnosticFloating" .. k] = { fg = col }
  end
  hl.DiagnosticUnnecessary = { fg = c.fg_muted }
  hl.DiagnosticDeprecated = { strikethrough = true }

  ---------------------------------------------------------------------------
  -- File trees — with vertical indent lines
  ---------------------------------------------------------------------------
  -- nvim-tree
  hl.NvimTreeNormal = { fg = c.fg_dim, bg = sidebar }
  hl.NvimTreeNormalNC = "NvimTreeNormal"
  hl.NvimTreeNormalFloat = "NormalFloat"
  hl.NvimTreeEndOfBuffer = { fg = sidebar == c.none and c.bg or sidebar }
  hl.NvimTreeWinSeparator = { fg = c.border, bg = c.none }
  hl.NvimTreeCursorLine = { bg = c.bg_highlight }
  hl.NvimTreeCursorLineNr = "CursorLineNr"
  hl.NvimTreeSignColumn = { bg = sidebar }
  hl.NvimTreeRootFolder = { fg = c.fg, bold = true }
  hl.NvimTreeFolderName = { fg = c.fg_dim }
  hl.NvimTreeOpenedFolderName = { fg = c.fg, bold = bold }
  hl.NvimTreeEmptyFolderName = { fg = c.fg_muted }
  hl.NvimTreeSymlinkFolderName = { fg = c.teal }
  hl.NvimTreeFolderIcon = { fg = c.blue }
  hl.NvimTreeFolderArrowOpen = { fg = c.fg_muted }
  hl.NvimTreeFolderArrowClosed = { fg = c.fg_muted }
  hl.NvimTreeFileIcon = { fg = c.fg_muted }
  hl.NvimTreeIndentMarker = { fg = c.border_strong } -- the │ └ ├ lines
  hl.NvimTreeSymlink = { fg = c.teal, underline = true }
  hl.NvimTreeExecFile = { fg = c.green }
  hl.NvimTreeSpecialFile = { fg = c.amber }
  hl.NvimTreeImageFile = { fg = c.purple }
  hl.NvimTreeOpenedHL = { fg = c.fg, bold = bold }
  hl.NvimTreeModifiedIcon = { fg = c.amber }
  hl.NvimTreeBookmarkIcon = { fg = c.pink }
  hl.NvimTreeBookmarkHL = { fg = c.pink }
  hl.NvimTreeHiddenDisplay = { fg = c.fg_muted }
  hl.NvimTreeDotfile = { fg = c.fg_muted }
  hl.NvimTreeGitIgnoredIcon = { fg = c.line_nr }
  hl.NvimTreeGitFileIgnoredHL = { fg = c.line_nr }
  hl.NvimTreeGitFolderIgnoredHL = { fg = c.line_nr }
  hl.NvimTreeGitDirtyIcon = { fg = c.amber }
  hl.NvimTreeGitStagedIcon = { fg = c.green }
  hl.NvimTreeGitNewIcon = { fg = c.green }
  hl.NvimTreeGitDeletedIcon = { fg = c.red }
  hl.NvimTreeGitRenamedIcon = { fg = c.purple }
  hl.NvimTreeGitMergeIcon = { fg = c.pink }
  hl.NvimTreeGitFileDirtyHL = { fg = c.amber }
  hl.NvimTreeGitFileNewHL = { fg = c.green }
  hl.NvimTreeGitFileStagedHL = { fg = c.green }
  hl.NvimTreeGitFileDeletedHL = { fg = c.red }
  hl.NvimTreeGitFolderDirtyHL = { fg = c.amber }
  hl.NvimTreeGitFolderNewHL = { fg = c.green }
  hl.NvimTreeDiagnosticErrorIcon = { fg = c.red }
  hl.NvimTreeDiagnosticWarnIcon = { fg = c.amber }
  hl.NvimTreeDiagnosticInfoIcon = { fg = c.blue }
  hl.NvimTreeDiagnosticHintIcon = { fg = c.teal }
  hl.NvimTreeLiveFilterPrefix = { fg = c.pink, bold = true }
  hl.NvimTreeLiveFilterValue = { fg = c.fg, bold = true }
  hl.NvimTreeWindowPicker = { fg = c.bg, bg = c.blue, bold = true }
  hl.NvimTreeCopiedHL = { fg = c.bg, bg = c.green }
  hl.NvimTreeCutHL = { fg = c.bg, bg = c.red }

  -- neo-tree
  hl.NeoTreeNormal = { fg = c.fg_dim, bg = sidebar }
  hl.NeoTreeNormalNC = "NeoTreeNormal"
  hl.NeoTreeEndOfBuffer = "NvimTreeEndOfBuffer"
  hl.NeoTreeWinSeparator = "NvimTreeWinSeparator"
  hl.NeoTreeCursorLine = { bg = c.bg_highlight }
  hl.NeoTreeIndentMarker = { fg = c.border_strong }
  hl.NeoTreeExpander = { fg = c.fg_muted }
  hl.NeoTreeRootName = { fg = c.fg, bold = true }
  hl.NeoTreeDirectoryName = { fg = c.fg_dim }
  hl.NeoTreeDirectoryIcon = { fg = c.blue }
  hl.NeoTreeFileName = { fg = c.fg_dim }
  hl.NeoTreeFileNameOpened = { fg = c.fg, bold = bold }
  hl.NeoTreeDotfile = { fg = c.fg_muted }
  hl.NeoTreeHiddenByName = { fg = c.fg_muted }
  hl.NeoTreeDimText = { fg = c.fg_muted }
  hl.NeoTreeFloatBorder = "FloatBorder"
  hl.NeoTreeTitleBar = { fg = c.bg, bg = c.fg, bold = true }
  hl.NeoTreeGitAdded = { fg = c.git_add }
  hl.NeoTreeGitModified = { fg = c.amber }
  hl.NeoTreeGitDeleted = { fg = c.git_delete }
  hl.NeoTreeGitUntracked = { fg = c.green, italic = true }
  hl.NeoTreeGitIgnored = { fg = c.line_nr }
  hl.NeoTreeGitConflict = { fg = c.pink, bold = true }
  hl.NeoTreeGitStaged = { fg = c.green }
  hl.NeoTreeGitUnstaged = { fg = c.amber }
  hl.NeoTreeModified = { fg = c.amber }
  hl.NeoTreeTabActive = { fg = c.fg, bg = sidebar, bold = true }
  hl.NeoTreeTabInactive = { fg = c.fg_muted, bg = c.bg_dark }
  hl.NeoTreeTabSeparatorActive = { fg = c.border, bg = sidebar }
  hl.NeoTreeTabSeparatorInactive = { fg = c.border, bg = c.bg_dark }

  -- oil.nvim
  hl.OilDir = { fg = c.blue, bold = bold }
  hl.OilDirIcon = { fg = c.blue }
  hl.OilLink = { fg = c.teal }
  hl.OilCreate = { fg = c.green }
  hl.OilDelete = { fg = c.red }
  hl.OilMove = { fg = c.amber }
  hl.OilCopy = { fg = c.purple }
  hl.OilChange = { fg = c.amber }

  ---------------------------------------------------------------------------
  -- Indent guides (vertical lines in the buffer)
  ---------------------------------------------------------------------------
  hl.IblIndent = { fg = c.indent, nocombine = true }
  hl.IblWhitespace = { fg = c.indent, nocombine = true }
  hl.IblScope = { fg = c.indent_scope, nocombine = true }
  hl.IndentBlanklineChar = "IblIndent"
  hl.IndentBlanklineContextChar = "IblScope"
  hl.MiniIndentscopeSymbol = { fg = c.indent_scope, nocombine = true }
  hl.MiniIndentscopePrefix = { nocombine = true }
  hl.SnacksIndent = { fg = c.indent, nocombine = true }
  hl.SnacksIndentScope = { fg = c.indent_scope, nocombine = true }
  hl.SnacksIndentChunk = { fg = c.indent_scope, nocombine = true }

  ---------------------------------------------------------------------------
  -- Git
  ---------------------------------------------------------------------------
  hl.GitSignsAdd = { fg = c.git_add }
  hl.GitSignsChange = { fg = c.git_change }
  hl.GitSignsDelete = { fg = c.git_delete }
  hl.GitSignsTopdelete = "GitSignsDelete"
  hl.GitSignsChangedelete = "GitSignsChange"
  hl.GitSignsUntracked = { fg = c.fg_muted }
  hl.GitSignsAddInline = { bg = soft(c.git_add, 0.28) }
  hl.GitSignsDeleteInline = { bg = soft(c.git_delete, 0.28) }
  hl.GitSignsChangeInline = { bg = soft(c.git_change, 0.28) }
  hl.GitSignsCurrentLineBlame = { fg = c.fg_muted, italic = true }
  hl.NeogitBranch = { fg = c.purple, bold = true }
  hl.NeogitRemote = { fg = c.blue, bold = true }
  hl.NeogitHunkHeader = { fg = c.fg_dim, bg = c.bg_highlight }
  hl.NeogitHunkHeaderHighlight = { fg = c.fg, bg = c.bg_popup_sel, bold = true }
  hl.NeogitDiffAdd = { fg = c.git_add, bg = soft(c.git_add, 0.10) }
  hl.NeogitDiffDelete = { fg = c.git_delete, bg = soft(c.git_delete, 0.10) }
  hl.NeogitDiffAddHighlight = { fg = c.git_add, bg = soft(c.git_add, 0.16) }
  hl.NeogitDiffDeleteHighlight = { fg = c.git_delete, bg = soft(c.git_delete, 0.16) }
  hl.NeogitDiffContextHighlight = { bg = c.bg_highlight }
  hl.DiffviewFilePanelTitle = { fg = c.fg, bold = true }
  hl.DiffviewFilePanelCounter = { fg = c.blue }
  hl.DiffviewNormal = "NormalSB"

  ---------------------------------------------------------------------------
  -- Pickers
  ---------------------------------------------------------------------------
  hl.TelescopeNormal = { fg = c.fg_dim, bg = float }
  hl.TelescopeBorder = { fg = c.border_strong, bg = float }
  hl.TelescopeTitle = { fg = c.bg, bg = c.fg, bold = true }
  hl.TelescopePromptNormal = { fg = c.fg, bg = float }
  hl.TelescopePromptBorder = { fg = c.border_strong, bg = float }
  hl.TelescopePromptTitle = { fg = c.bg, bg = c.blue_strong, bold = true }
  hl.TelescopePromptPrefix = { fg = c.blue }
  hl.TelescopeSelection = { fg = c.fg, bg = c.bg_popup_sel, bold = bold }
  hl.TelescopeSelectionCaret = { fg = c.blue, bg = c.bg_popup_sel }
  hl.TelescopeMultiSelection = { fg = c.purple }
  hl.TelescopeMatching = { fg = c.blue, bold = true }
  hl.TelescopeResultsDiffAdd = "Added"
  hl.TelescopeResultsDiffChange = "Changed"
  hl.TelescopeResultsDiffDelete = "Removed"

  hl.FzfLuaNormal = "TelescopeNormal"
  hl.FzfLuaBorder = "TelescopeBorder"
  hl.FzfLuaTitle = "TelescopeTitle"
  hl.FzfLuaCursorLine = "TelescopeSelection"
  hl.FzfLuaSearch = { fg = c.blue, bold = true }

  hl.SnacksPickerMatch = { fg = c.blue, bold = true }
  hl.SnacksPickerDir = { fg = c.fg_muted }
  hl.SnacksPickerBorder = "FloatBorder"
  hl.SnacksPickerTitle = "TelescopeTitle"
  hl.SnacksDashboardHeader = { fg = c.fg }
  hl.SnacksDashboardIcon = { fg = c.blue }
  hl.SnacksDashboardKey = { fg = c.pink, bold = true }
  hl.SnacksDashboardDesc = { fg = c.fg_dim }
  hl.SnacksDashboardFooter = { fg = c.fg_muted, italic = true }
  hl.SnacksNotifierBorderInfo = { fg = c.blue }
  hl.SnacksNotifierBorderWarn = { fg = c.amber }
  hl.SnacksNotifierBorderError = { fg = c.red }

  ---------------------------------------------------------------------------
  -- Completion
  ---------------------------------------------------------------------------
  hl.CmpItemAbbr = { fg = c.fg_dim }
  hl.CmpItemAbbrDeprecated = { fg = c.fg_muted, strikethrough = true }
  hl.CmpItemAbbrMatch = { fg = c.blue, bold = true }
  hl.CmpItemAbbrMatchFuzzy = { fg = c.blue }
  hl.CmpItemMenu = { fg = c.fg_muted }
  hl.CmpGhostText = { fg = c.line_nr, italic = true }
  hl.BlinkCmpMenu = "Pmenu"
  hl.BlinkCmpMenuBorder = "FloatBorder"
  hl.BlinkCmpMenuSelection = "PmenuSel"
  hl.BlinkCmpLabelMatch = { fg = c.blue, bold = true }
  hl.BlinkCmpLabelDeprecated = { fg = c.fg_muted, strikethrough = true }
  hl.BlinkCmpGhostText = "CmpGhostText"
  hl.BlinkCmpDoc = "NormalFloat"
  hl.BlinkCmpDocBorder = "FloatBorder"
  hl.BlinkCmpSignatureHelpBorder = "FloatBorder"
  hl.BlinkCmpSignatureHelpActiveParameter = "LspSignatureActiveParameter"

  local kinds = {
    Text = c.fg_dim, Method = c.purple, Function = c.purple, Constructor = c.teal,
    Field = c.fg, Variable = c.fg, Class = c.teal, Interface = c.teal, Module = c.teal,
    Property = c.fg, Unit = c.blue, Value = c.blue, Enum = c.teal, Keyword = c.pink,
    Snippet = c.amber, Color = c.pink, File = c.fg_dim, Reference = c.blue, Folder = c.blue,
    EnumMember = c.blue, Constant = c.blue, Struct = c.teal, Event = c.amber,
    Operator = c.fg_dim, TypeParameter = c.teal, Copilot = c.fg_muted, Namespace = c.teal,
    Package = c.teal, String = c.green, Number = c.blue, Boolean = c.blue, Array = c.amber,
    Object = c.amber, Key = c.pink, Null = c.fg_muted,
  }
  for kind, col in pairs(kinds) do
    hl["CmpItemKind" .. kind] = { fg = col }
    hl["BlinkCmpKind" .. kind] = { fg = col }
    hl["NavicIcons" .. kind] = { fg = col }
    hl["Aerial" .. kind .. "Icon"] = { fg = col }
  end
  hl.NavicText = { fg = c.fg_dim }
  hl.NavicSeparator = { fg = c.fg_muted }

  ---------------------------------------------------------------------------
  -- UI plugins
  ---------------------------------------------------------------------------
  -- bufferline
  hl.BufferLineFill = { bg = c.bg_dark }
  hl.BufferLineBackground = { fg = c.fg_muted, bg = c.bg_dark }
  hl.BufferLineBufferSelected = { fg = c.fg, bg = c.bg, bold = true, italic = false }
  hl.BufferLineBufferVisible = { fg = c.fg_dim, bg = c.bg_dark }
  hl.BufferLineIndicatorSelected = { fg = c.blue_strong, bg = c.bg }
  hl.BufferLineSeparator = { fg = c.bg_dark, bg = c.bg_dark }
  hl.BufferLineSeparatorSelected = { fg = c.bg_dark, bg = c.bg }
  hl.BufferLineModifiedSelected = { fg = c.amber, bg = c.bg }
  hl.BufferLineModified = { fg = c.amber, bg = c.bg_dark }

  -- which-key
  hl.WhichKey = { fg = c.pink, bold = true }
  hl.WhichKeyGroup = { fg = c.blue }
  hl.WhichKeyDesc = { fg = c.fg_dim }
  hl.WhichKeySeparator = { fg = c.fg_muted }
  hl.WhichKeyValue = { fg = c.fg_muted }
  hl.WhichKeyNormal = "NormalFloat"
  hl.WhichKeyBorder = "FloatBorder"

  -- noice / notify
  hl.NoiceCmdlinePopup = "NormalFloat"
  hl.NoiceCmdlinePopupBorder = "FloatBorder"
  hl.NoiceCmdlineIcon = { fg = c.blue }
  hl.NoiceCmdlinePopupTitle = { fg = c.fg, bold = true }
  hl.NoiceConfirmBorder = "FloatBorder"
  hl.NoiceMini = { fg = c.fg_dim, bg = c.bg_dark }
  hl.NotifyBackground = { bg = c.bg_float }
  for lvl, col in pairs({ ERROR = c.red, WARN = c.amber, INFO = c.blue, DEBUG = c.fg_muted, TRACE = c.purple }) do
    hl["Notify" .. lvl .. "Border"] = { fg = col }
    hl["Notify" .. lvl .. "Icon"] = { fg = col }
    hl["Notify" .. lvl .. "Title"] = { fg = col, bold = true }
    hl["Notify" .. lvl .. "Body"] = "NormalFloat"
  end

  -- trouble
  hl.TroubleNormal = "NormalSB"
  hl.TroubleNormalNC = "NormalSB"
  hl.TroubleText = { fg = c.fg_dim }
  hl.TroubleCount = { fg = c.pink, bg = c.bg_highlight }
  hl.TroubleIndent = { fg = c.border_strong }

  -- lazy / mason
  hl.LazyH1 = { fg = c.bg, bg = c.fg, bold = true }
  hl.LazyButton = { fg = c.fg_dim, bg = c.bg_highlight }
  hl.LazyButtonActive = { fg = c.bg, bg = c.blue_strong, bold = true }
  hl.LazySpecial = { fg = c.blue }
  hl.LazyProgressDone = { fg = c.blue }
  hl.LazyProgressTodo = { fg = c.border }
  hl.LazyReasonPlugin = { fg = c.purple }
  hl.MasonHeader = "LazyH1"
  hl.MasonHighlight = { fg = c.blue }
  hl.MasonHighlightBlock = { fg = c.bg, bg = c.blue_strong }
  hl.MasonHighlightBlockBold = { fg = c.bg, bg = c.blue_strong, bold = true }
  hl.MasonMuted = { fg = c.fg_muted }
  hl.MasonMutedBlock = { fg = c.fg_dim, bg = c.bg_highlight }

  -- dashboard / alpha
  hl.DashboardHeader = { fg = c.fg }
  hl.DashboardCenter = { fg = c.fg_dim }
  hl.DashboardShortCut = { fg = c.pink }
  hl.DashboardFooter = { fg = c.fg_muted, italic = true }
  hl.AlphaHeader = "DashboardHeader"
  hl.AlphaButtons = { fg = c.fg_dim }
  hl.AlphaShortcut = { fg = c.pink }
  hl.AlphaFooter = "DashboardFooter"

  -- motion
  hl.FlashLabel = { fg = c.bg, bg = c.pink, bold = true }
  hl.FlashMatch = { fg = c.fg, bg = c.bg_search }
  hl.FlashCurrent = { fg = c.bg, bg = c.blue }
  hl.FlashBackdrop = { fg = c.line_nr }
  hl.LeapLabel = "FlashLabel"
  hl.HopNextKey = { fg = c.pink, bold = true }
  hl.HopNextKey1 = { fg = c.blue, bold = true }
  hl.HopNextKey2 = { fg = c.teal }
  hl.HopUnmatched = { fg = c.line_nr }

  -- illuminate
  hl.IlluminatedWordText = "LspReferenceText"
  hl.IlluminatedWordRead = "LspReferenceRead"
  hl.IlluminatedWordWrite = "LspReferenceWrite"

  -- rainbow-delimiters (calm, Geist accents)
  local rainbow = { c.fg_dim, c.blue, c.purple, c.pink, c.amber, c.teal, c.green }
  local names = { "Red", "Yellow", "Blue", "Orange", "Green", "Violet", "Cyan" }
  for i, n in ipairs(names) do
    hl["RainbowDelimiter" .. n] = { fg = rainbow[i] }
  end

  -- treesitter-context
  hl.TreesitterContext = { bg = c.bg_highlight }
  hl.TreesitterContextLineNumber = { fg = c.fg_muted, bg = c.bg_highlight }
  hl.TreesitterContextBottom = { sp = c.border, underline = true }

  -- dap
  hl.DapBreakpoint = { fg = c.red }
  hl.DapStopped = { fg = c.green }
  hl.DapStoppedLine = { bg = soft(c.green, 0.10) }
  hl.DapUIScope = { fg = c.blue }
  hl.DapUIType = { fg = c.teal }
  hl.DapUIDecoration = { fg = c.border_strong }
  hl.DapUIThread = { fg = c.green }
  hl.DapUIStoppedThread = { fg = c.blue }
  hl.DapUISource = { fg = c.purple }
  hl.DapUILineNumber = { fg = c.blue }
  hl.DapUIFloatBorder = "FloatBorder"
  hl.DapUIWatchesEmpty = { fg = c.red }
  hl.DapUIWatchesValue = { fg = c.green }
  hl.DapUIWatchesError = { fg = c.red }
  hl.DapUIBreakpointsPath = { fg = c.blue }
  hl.DapUIBreakpointsCurrentLine = { fg = c.green, bold = true }

  -- markdown
  hl.RenderMarkdownCode = { bg = c.bg_highlight }
  hl.RenderMarkdownCodeInline = { fg = c.green, bg = c.bg_highlight }
  for i, col in ipairs({ c.blue, c.purple, c.pink, c.amber, c.green, c.teal }) do
    hl["RenderMarkdownH" .. i] = { fg = col, bold = true }
    hl["RenderMarkdownH" .. i .. "Bg"] = { bg = soft(col, 0.10) }
  end
  hl.markdownHeadingDelimiter = { fg = c.fg_muted, bold = true }
  hl.markdownCode = { fg = c.green }
  hl.markdownCodeBlock = { fg = c.fg_dim }
  hl.markdownLinkText = { fg = c.blue, underline = true }

  -- mini.nvim bits
  hl.MiniStatuslineModeNormal = { fg = c.bg, bg = c.fg, bold = true }
  hl.MiniStatuslineModeInsert = { fg = c.bg, bg = c.blue, bold = true }
  hl.MiniStatuslineModeVisual = { fg = c.bg, bg = c.purple, bold = true }
  hl.MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true }
  hl.MiniStatuslineModeCommand = { fg = c.bg, bg = c.amber, bold = true }
  hl.MiniStatuslineDevinfo = { fg = c.fg_dim, bg = c.bg_highlight }
  hl.MiniStatuslineFilename = { fg = c.fg_muted, bg = c.bg_dark }
  hl.MiniStatuslineFileinfo = "MiniStatuslineDevinfo"
  hl.MiniStatuslineInactive = { fg = c.fg_muted, bg = c.bg_dark }
  hl.MiniCursorword = { bg = c.bg_popup_sel }
  hl.MiniCursorwordCurrent = { bg = c.bg_popup_sel }
  hl.MiniFilesNormal = "NormalFloat"
  hl.MiniFilesBorder = "FloatBorder"
  hl.MiniFilesTitleFocused = { fg = c.fg, bold = true }
  hl.MiniFilesDirectory = { fg = c.blue }
  hl.MiniPickMatchRanges = { fg = c.blue, bold = true }
  hl.MiniTablineCurrent = { fg = c.fg, bg = c.bg, bold = true }
  hl.MiniTablineHidden = { fg = c.fg_muted, bg = c.bg_dark }
  hl.MiniTablineVisible = { fg = c.fg_dim, bg = c.bg_dark }
  hl.MiniTablineFill = { bg = c.bg_dark }

  -- headlines / misc
  hl.HealthError = { fg = c.red }
  hl.HealthWarning = { fg = c.amber }
  hl.HealthSuccess = { fg = c.green }
  hl.healthError = "HealthError"
  hl.healthWarning = "HealthWarning"
  hl.healthSuccess = "HealthSuccess"

  return hl
end

function M.terminal(c)
  vim.g.terminal_color_0 = c.bg_highlight
  vim.g.terminal_color_8 = c.line_nr
  vim.g.terminal_color_1 = c.red
  vim.g.terminal_color_9 = c.red
  vim.g.terminal_color_2 = c.green
  vim.g.terminal_color_10 = c.green
  vim.g.terminal_color_3 = c.amber
  vim.g.terminal_color_11 = c.amber
  vim.g.terminal_color_4 = c.blue
  vim.g.terminal_color_12 = c.blue
  vim.g.terminal_color_5 = c.purple
  vim.g.terminal_color_13 = c.pink
  vim.g.terminal_color_6 = c.teal
  vim.g.terminal_color_14 = c.teal
  vim.g.terminal_color_7 = c.fg_dim
  vim.g.terminal_color_15 = c.fg
end

return M
