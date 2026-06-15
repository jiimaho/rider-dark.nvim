-- rider-dark.nvim
-- Neovim colorscheme matching JetBrains Rider Dark
-- Colors extracted from RiderDark.xml (Rider UI Theme Pack)

vim.cmd('hi clear')
if vim.fn.exists('syntax_on') == 1 then
  vim.cmd('syntax reset')
end
vim.g.colors_name = 'rider-dark'

local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Exact hex values from RiderDark.xml
local c = {
  -- Editor base
  bg            = '#262626',  -- TEXT.BACKGROUND
  fg            = '#d0d0d0',  -- TEXT.FOREGROUND
  cursor_line   = '#202424',  -- CARET_ROW_COLOR
  gutter        = '#282828',  -- GUTTER_BACKGROUND
  line_nr       = '#808080',  -- LINE_NUMBERS_COLOR
  selection     = '#08335e',  -- SELECTION_BACKGROUND
  folded_bg     = '#303030',  -- READONLY_BACKGROUND
  border        = '#404040',  -- INDENT_GUIDE / RIGHT_MARGIN_COLOR
  statusline    = '#1e1e1e',

  -- Syntax
  keyword       = '#6C95EB',  -- DEFAULT_KEYWORD
  type_class    = '#C191FF',  -- DEFAULT_CLASS_NAME, interfaces, namespaces, metadata
  type_struct   = '#E1BFFF',  -- STRUCT/ENUM/DELEGATE identifiers
  method        = '#39CC9B',  -- DEFAULT_FUNCTION_DECLARATION/CALL, extensions
  field         = '#66C3CC',  -- DEFAULT_INSTANCE_FIELD, static field, constants
  string_lit    = '#C9A26D',  -- DEFAULT_STRING
  string_escape = '#D688D4',  -- DEFAULT_VALID_STRING_ESCAPE
  string_esc2   = '#66C3CC',  -- STRING_ESCAPE_CHARACTER_2
  number        = '#ED94C0',  -- DEFAULT_NUMBER
  comment       = '#85C46C',  -- DEFAULT_LINE/BLOCK/DOC_COMMENT
  doc_tag       = '#487D34',  -- DEFAULT_DOC_COMMENT_TAG
  doc_val       = '#C9A26D',  -- DEFAULT_DOC_COMMENT_TAG_VALUE
  ident         = '#BDBDBD',  -- DEFAULT_IDENTIFIER, locals, parameters
  operator      = '#BDBDBD',  -- DEFAULT_OPERATION_SIGN
  event         = '#ED94C0',  -- EVENT_IDENTIFIER
  format_item   = '#C191FF',  -- FORMAT_STRING_ITEM
  predefined    = '#F0F0F0',  -- DEFAULT_PREDEFINED_SYMBOL
  label         = '#F0F0F0',  -- DEFAULT_LABEL
  inactive_pp   = '#787878',  -- INACTIVE_PREPROCESSOR_BRANCH
  todo_fg       = '#66C3CC',  -- TODO_DEFAULT
  entity        = '#FFD49E',  -- DEFAULT_ENTITY

  -- Diagnostics
  error         = '#FF5647',
  warning       = '#F5D86A',
  info          = '#6C95EB',
  hint          = '#85C46C',

  -- Git
  git_add       = '#85C46C',
  git_change    = '#6C95EB',
  git_delete    = '#FF5647',
  git_add_bg    = '#2C4722',
  git_del_bg    = '#BF3428',
  git_mod_bg    = '#293A5F',
}

-- ─── Base UI ──────────────────────────────────────────────────────────────────
hl('Normal',             { fg = c.fg,      bg = c.bg })
hl('NormalFloat',        { fg = c.fg,      bg = '#2a2a2a' })
hl('NormalNC',           { fg = c.fg,      bg = c.bg })
hl('ColorColumn',        { bg = '#303030' })
hl('Conceal',            { fg = c.line_nr })
hl('Cursor',             { fg = c.bg,      bg = '#F0F0F0' })
hl('CursorIM',           { fg = c.bg,      bg = '#F0F0F0' })
hl('CursorLine',         { bg = c.cursor_line })
hl('CursorLineNr',       { fg = c.line_nr, bg = c.cursor_line })
hl('Directory',          { fg = c.keyword })
hl('EndOfBuffer',        { fg = '#404040' })
hl('ErrorMsg',           { fg = c.error })
hl('FoldColumn',         { fg = c.line_nr, bg = c.gutter })
hl('Folded',             { fg = c.line_nr, bg = c.folded_bg })
hl('IncSearch',          { fg = c.bg,      bg = c.warning, bold = true })
hl('LineNr',             { fg = c.line_nr, bg = c.gutter })
hl('LineNrAbove',        { fg = c.line_nr, bg = c.gutter })
hl('LineNrBelow',        { fg = c.line_nr, bg = c.gutter })
hl('MatchParen',         { fg = '#F0F0F0', bg = '#404040', bold = true })
hl('ModeMsg',            { fg = c.fg })
hl('MoreMsg',            { fg = c.comment })
hl('NonText',            { fg = '#404040' })
hl('Pmenu',              { fg = c.fg,      bg = '#2a2a2a' })
hl('PmenuSel',           { fg = c.fg,      bg = c.selection })
hl('PmenuSbar',          { bg = '#383838' })
hl('PmenuThumb',         { bg = '#606060' })
hl('Question',           { fg = c.comment })
hl('QuickFixLine',       { bg = c.selection })
hl('Search',             { fg = c.fg,      bg = '#484012' })
hl('SignColumn',         { fg = c.line_nr, bg = c.gutter })
hl('SpecialKey',         { fg = '#404040' })
hl('SpellBad',           { undercurl = true, sp = c.error })
hl('SpellCap',           { undercurl = true, sp = c.warning })
hl('SpellRare',          { undercurl = true, sp = c.hint })
hl('StatusLine',         { fg = c.fg,      bg = c.statusline })
hl('StatusLineNC',       { fg = c.line_nr, bg = c.statusline })
hl('Substitute',         { fg = c.bg,      bg = c.error })
hl('TabLine',            { fg = c.line_nr, bg = c.statusline })
hl('TabLineFill',        { bg = c.statusline })
hl('TabLineSel',         { fg = c.fg,      bg = c.bg, bold = true })
hl('Title',              { fg = c.type_class, bold = true })
hl('Visual',             { bg = c.selection })
hl('VisualNOS',          { bg = c.selection })
hl('WarningMsg',         { fg = c.warning })
hl('Whitespace',         { fg = '#404040' })
hl('WildMenu',           { fg = c.fg,      bg = c.selection })
hl('WinBar',             { fg = c.fg,      bg = c.statusline })
hl('WinBarNC',           { fg = c.line_nr, bg = c.statusline })
hl('WinSeparator',       { fg = c.border })
hl('FloatBorder',        { fg = c.border,  bg = '#2a2a2a' })
hl('FloatTitle',         { fg = c.type_class, bg = '#2a2a2a', bold = true })

-- ─── Syntax (legacy groups) ───────────────────────────────────────────────────
hl('Comment',        { fg = c.comment,    italic = true })
hl('Constant',       { fg = c.field,      bold = true })
hl('String',         { fg = c.string_lit })
hl('Character',      { fg = c.string_lit })
hl('Number',         { fg = c.number })
hl('Boolean',        { fg = c.keyword })
hl('Float',          { fg = c.number })
hl('Identifier',     { fg = c.ident })
hl('Function',       { fg = c.method })
hl('Statement',      { fg = c.keyword })
hl('Conditional',    { fg = c.keyword })
hl('Repeat',         { fg = c.keyword })
hl('Label',          { fg = c.label,      bold = true })
hl('Operator',       { fg = c.operator })
hl('Keyword',        { fg = c.keyword })
hl('Exception',      { fg = c.keyword })
hl('PreProc',        { fg = c.keyword })
hl('Include',        { fg = c.keyword })
hl('Define',         { fg = c.keyword })
hl('Macro',          { fg = c.keyword })
hl('PreCondit',      { fg = c.inactive_pp })
hl('Type',           { fg = c.type_class })
hl('StorageClass',   { fg = c.keyword })
hl('Structure',      { fg = c.type_struct })
hl('Typedef',        { fg = c.type_class })
hl('Special',        { fg = c.string_escape })
hl('SpecialChar',    { fg = c.string_escape })
hl('Tag',            { fg = c.type_class })
hl('Delimiter',      { fg = c.ident })
hl('SpecialComment', { fg = c.doc_tag,    italic = true })
hl('Debug',          { fg = c.warning })
hl('Error',          { fg = c.error })
hl('Todo',           { fg = c.todo_fg,    bold = true, italic = true })
hl('Underlined',     { underline = true })

-- ─── Treesitter ───────────────────────────────────────────────────────────────
hl('@comment',                   { fg = c.comment,    italic = true })
hl('@comment.documentation',     { fg = c.comment,    italic = true })
hl('@comment.todo',              { fg = c.todo_fg,    bold = true, italic = true })

hl('@keyword',                   { fg = c.keyword })
hl('@keyword.function',          { fg = c.keyword })
hl('@keyword.operator',          { fg = c.keyword })
hl('@keyword.return',            { fg = c.keyword })
hl('@keyword.import',            { fg = c.keyword })
hl('@keyword.repeat',            { fg = c.keyword })
hl('@keyword.conditional',       { fg = c.keyword })
hl('@keyword.exception',         { fg = c.keyword })
hl('@keyword.modifier',          { fg = c.keyword })
hl('@keyword.coroutine',         { fg = c.keyword })

hl('@type',                      { fg = c.type_class })
hl('@type.builtin',              { fg = c.keyword })   -- string, int, bool → keyword color
hl('@type.qualifier',            { fg = c.keyword })
hl('@type.definition',           { fg = c.type_class })

hl('@function',                  { fg = c.method })
hl('@function.call',             { fg = c.method })
hl('@function.builtin',          { fg = c.method })
hl('@function.method',           { fg = c.method })
hl('@function.method.call',      { fg = c.method })
hl('@constructor',               { fg = c.type_class })

hl('@variable',                  { fg = c.ident })
hl('@variable.builtin',          { fg = c.predefined })
hl('@variable.parameter',        { fg = c.ident })
hl('@variable.member',           { fg = c.field })

hl('@string',                    { fg = c.string_lit })
hl('@string.escape',             { fg = c.string_escape })
hl('@string.regexp',             { fg = c.string_lit })
hl('@string.special',            { fg = c.string_esc2 })
hl('@string.documentation',      { fg = c.comment,    italic = true })

hl('@number',                    { fg = c.number })
hl('@number.float',              { fg = c.number })
hl('@boolean',                   { fg = c.keyword })

hl('@constant',                  { fg = c.field,      bold = true })
hl('@constant.builtin',          { fg = c.field,      bold = true })
hl('@constant.macro',            { fg = c.field })

hl('@operator',                  { fg = c.operator })
hl('@punctuation.bracket',       { fg = c.ident })
hl('@punctuation.delimiter',     { fg = c.ident })
hl('@punctuation.special',       { fg = c.ident })

hl('@namespace',                 { fg = c.type_class })
hl('@module',                    { fg = c.type_class })
hl('@module.builtin',            { fg = c.type_class })

hl('@attribute',                 { fg = c.type_class })
hl('@attribute.builtin',         { fg = c.type_class })

hl('@property',                  { fg = c.field })
hl('@label',                     { fg = c.label,      bold = true })

hl('@tag',                       { fg = c.type_class })
hl('@tag.attribute',             { fg = c.field })
hl('@tag.delimiter',             { fg = c.ident })

hl('@markup.heading',            { fg = c.type_class, bold = true })
hl('@markup.link',               { fg = c.keyword,    underline = true })
hl('@markup.link.label',         { fg = c.field })
hl('@markup.list',               { fg = c.keyword })
hl('@markup.quote',              { fg = c.comment,    italic = true })
hl('@markup.raw',                { fg = c.string_lit })
hl('@markup.strikethrough',      { strikethrough = true })
hl('@markup.italic',             { italic = true })
hl('@markup.strong',             { bold = true })

hl('@diff.plus',                 { fg = c.git_add })
hl('@diff.minus',                { fg = c.git_delete })
hl('@diff.delta',                { fg = c.git_change })

-- ─── LSP Semantic Tokens (C# / Roslyn) ────────────────────────────────────────
hl('@lsp.type.class',            { fg = c.type_class })
hl('@lsp.type.interface',        { fg = c.type_class })
hl('@lsp.type.struct',           { fg = c.type_struct })
hl('@lsp.type.enum',             { fg = c.type_struct })
hl('@lsp.type.enumMember',       { fg = c.field,      bold = true })
hl('@lsp.type.typeParameter',    { fg = c.type_class })
hl('@lsp.type.namespace',        { fg = c.type_class })
hl('@lsp.type.decorator',        { fg = c.type_class })
hl('@lsp.type.event',            { fg = c.event })
hl('@lsp.type.delegate',         { fg = c.type_struct })

hl('@lsp.type.function',         { fg = c.method })
hl('@lsp.type.method',           { fg = c.method })

hl('@lsp.type.variable',         { fg = c.ident })
hl('@lsp.type.parameter',        { fg = c.ident })
hl('@lsp.type.property',         { fg = c.field })
hl('@lsp.type.field',            { fg = c.field })

hl('@lsp.type.keyword',          { fg = c.keyword })
hl('@lsp.type.modifier',         { fg = c.keyword })
hl('@lsp.type.operator',         { fg = c.operator })

hl('@lsp.type.string',           { fg = c.string_lit })
hl('@lsp.type.number',           { fg = c.number })
hl('@lsp.type.comment',          { fg = c.comment,    italic = true })
hl('@lsp.type.regexp',           { fg = c.string_lit })
hl('@lsp.type.formatSpecifier',  { fg = c.format_item })

-- Type modifiers
hl('@lsp.typemod.variable.readonly',       { fg = c.field,      bold = true })
hl('@lsp.typemod.variable.static',         { fg = c.field })
hl('@lsp.typemod.method.static',           { fg = c.method })
hl('@lsp.typemod.function.static',         { fg = c.method })
hl('@lsp.typemod.class.static',            { fg = c.type_class })
hl('@lsp.typemod.property.static',         { fg = c.field })
hl('@lsp.typemod.field.static',            { fg = c.field })
hl('@lsp.typemod.method.extension',        { fg = c.method })
hl('@lsp.typemod.variable.defaultLibrary', { fg = c.predefined })
hl('@lsp.typemod.class.defaultLibrary',    { fg = c.type_class })
hl('@lsp.typemod.struct.defaultLibrary',   { fg = c.type_struct })
hl('@lsp.typemod.keyword.documentation',   { fg = c.doc_tag })

-- ─── Diagnostics ──────────────────────────────────────────────────────────────
hl('DiagnosticError',             { fg = c.error })
hl('DiagnosticWarn',              { fg = c.warning })
hl('DiagnosticInfo',              { fg = c.info })
hl('DiagnosticHint',              { fg = c.hint })
hl('DiagnosticOk',                { fg = c.comment })
hl('DiagnosticVirtualTextError',  { fg = c.error,   italic = true })
hl('DiagnosticVirtualTextWarn',   { fg = c.warning, italic = true })
hl('DiagnosticVirtualTextInfo',   { fg = c.info,    italic = true })
hl('DiagnosticVirtualTextHint',   { fg = c.hint,    italic = true })
hl('DiagnosticUnderlineError',    { undercurl = true, sp = c.error })
hl('DiagnosticUnderlineWarn',     { undercurl = true, sp = c.warning })
hl('DiagnosticUnderlineInfo',     { undercurl = true, sp = c.info })
hl('DiagnosticUnderlineHint',     { undercurl = true, sp = c.hint })
hl('DiagnosticSignError',         { fg = c.error,   bg = c.gutter })
hl('DiagnosticSignWarn',          { fg = c.warning, bg = c.gutter })
hl('DiagnosticSignInfo',          { fg = c.info,    bg = c.gutter })
hl('DiagnosticSignHint',          { fg = c.hint,    bg = c.gutter })

-- ─── Git Signs ────────────────────────────────────────────────────────────────
hl('GitSignsAdd',       { fg = c.git_add,    bg = c.gutter })
hl('GitSignsChange',    { fg = c.git_change, bg = c.gutter })
hl('GitSignsDelete',    { fg = c.git_delete, bg = c.gutter })
hl('GitSignsAddNr',     { fg = c.git_add,    bg = c.gutter })
hl('GitSignsChangeNr',  { fg = c.git_change, bg = c.gutter })
hl('GitSignsDeleteNr',  { fg = c.git_delete, bg = c.gutter })
hl('GitSignsAddLn',     { bg = c.git_add_bg })
hl('GitSignsChangeLn',  { bg = c.git_mod_bg })
hl('GitSignsDeleteLn',  { bg = c.git_del_bg })

-- ─── Telescope ────────────────────────────────────────────────────────────────
hl('TelescopeNormal',         { fg = c.fg,         bg = c.statusline })
hl('TelescopeBorder',         { fg = c.border,     bg = c.statusline })
hl('TelescopePromptNormal',   { fg = c.fg,         bg = '#2a2a2a' })
hl('TelescopePromptBorder',   { fg = c.border,     bg = '#2a2a2a' })
hl('TelescopePromptTitle',    { fg = c.type_class, bold = true })
hl('TelescopeResultsTitle',   { fg = c.line_nr })
hl('TelescopePreviewTitle',   { fg = c.comment })
hl('TelescopeSelection',      { bg = c.selection })
hl('TelescopeSelectionCaret', { fg = c.keyword,    bg = c.selection })
hl('TelescopeMatching',       { fg = c.number,     bold = true })
hl('TelescopePromptPrefix',   { fg = c.keyword })
hl('TelescopeMultiSelection', { fg = c.field })

-- ─── Neo-tree ─────────────────────────────────────────────────────────────────
hl('NeoTreeNormal',          { fg = c.ident,      bg = c.statusline })
hl('NeoTreeNormalNC',        { fg = c.ident,      bg = c.statusline })
hl('NeoTreeWinSeparator',    { fg = c.border,     bg = c.statusline })
hl('NeoTreeEndOfBuffer',     { fg = c.statusline, bg = c.statusline })
hl('NeoTreeRootName',        { fg = c.type_class, bold = true })
hl('NeoTreeDirectoryName',   { fg = c.ident })
hl('NeoTreeDirectoryIcon',   { fg = c.keyword })
hl('NeoTreeFileIcon',        { fg = c.ident })
hl('NeoTreeFileName',        { fg = c.ident })
hl('NeoTreeFileNameOpened',  { fg = c.keyword })
hl('NeoTreeIndentMarker',    { fg = c.border })
hl('NeoTreeExpander',        { fg = c.line_nr })
hl('NeoTreeGitAdded',        { fg = c.git_add })
hl('NeoTreeGitConflict',     { fg = c.error })
hl('NeoTreeGitDeleted',      { fg = c.git_delete })
hl('NeoTreeGitIgnored',      { fg = c.line_nr })
hl('NeoTreeGitModified',     { fg = c.git_change })
hl('NeoTreeGitUnstaged',     { fg = c.git_change })
hl('NeoTreeGitUntracked',    { fg = c.git_add })

-- ─── DAP ──────────────────────────────────────────────────────────────────────
hl('DapBreakpoint',         { fg = c.error,   bg = c.gutter })
hl('DapStopped',            { fg = c.git_add, bg = c.gutter })
hl('DapBreakpointRejected', { fg = c.line_nr, bg = c.gutter })

-- ─── Indent lines (indent-blankline.nvim) ─────────────────────────────────────
hl('IblIndent', { fg = '#404040' })
hl('IblScope',  { fg = '#5a5a5a' })

-- ─── Completion ───────────────────────────────────────────────────────────────
hl('CmpItemAbbr',              { fg = c.ident })
hl('CmpItemAbbrDeprecated',    { fg = c.line_nr, strikethrough = true })
hl('CmpItemAbbrMatch',         { fg = c.number,  bold = true })
hl('CmpItemAbbrMatchFuzzy',    { fg = c.number })
hl('CmpItemKindClass',         { fg = c.type_class })
hl('CmpItemKindInterface',     { fg = c.type_class })
hl('CmpItemKindStruct',        { fg = c.type_struct })
hl('CmpItemKindEnum',          { fg = c.type_struct })
hl('CmpItemKindEnumMember',    { fg = c.field })
hl('CmpItemKindFunction',      { fg = c.method })
hl('CmpItemKindMethod',        { fg = c.method })
hl('CmpItemKindConstructor',   { fg = c.type_class })
hl('CmpItemKindField',         { fg = c.field })
hl('CmpItemKindProperty',      { fg = c.field })
hl('CmpItemKindEvent',         { fg = c.event })
hl('CmpItemKindVariable',      { fg = c.ident })
hl('CmpItemKindConstant',      { fg = c.field,  bold = true })
hl('CmpItemKindKeyword',       { fg = c.keyword })
hl('CmpItemKindSnippet',       { fg = c.string_lit })
hl('CmpItemKindText',          { fg = c.ident })
hl('CmpItemKindModule',        { fg = c.type_class })
hl('CmpItemKindFile',          { fg = c.ident })
hl('CmpItemKindFolder',        { fg = c.keyword })
hl('CmpItemMenu',              { fg = c.line_nr })
