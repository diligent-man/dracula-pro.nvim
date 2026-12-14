" Configuration: {{{
if v:version > 580
  highlight clear
  if exists('syntax_on')
    syntax reset
  endif
endif

let g:colors_name = 'dracula_pro'

if !(has('termguicolors') && &termguicolors) && !has('gui_running') && &t_Co != 256
  finish
endif


" Palette: {{{
let s:red          = g:dracula_pro#palette.red
let s:cyan         = g:dracula_pro#palette.cyan
let s:pink         = g:dracula_pro#palette.pink
let s:grey         = g:dracula_pro#palette.grey
let s:green        = g:dracula_pro#palette.green
let s:light_green  = g:dracula_pro#palette.light_green
let s:white        = g:dracula_pro#palette.white
let s:black        = g:dracula_pro#palette.black
let s:orange       = g:dracula_pro#palette.orange
let s:purple       = g:dracula_pro#palette.purple
let s:yellow       = g:dracula_pro#palette.yellow
let s:soft_blue    = g:dracula_pro#palette.soft_blue
let s:slate_grey   = g:dracula_pro#palette.slate_grey

let s:fg           = g:dracula_pro#palette.fg

let s:bg           = g:dracula_pro#palette.bg
let s:bgdark       = g:dracula_pro#palette.bgdark
let s:bglight      = g:dracula_pro#palette.bglight
let s:bgdarker     = g:dracula_pro#palette.bgdarker
let s:bglighter    = g:dracula_pro#palette.bglighter
let s:bgfold       = g:dracula_pro#palette.bgfold

let s:subtle       = g:dracula_pro#palette.subtle
let s:comment      = g:dracula_pro#palette.comment
let s:selection    = g:dracula_pro#palette.selection

let s:linenr       = g:dracula_pro#palette.slate_grey
let s:cursorlinenr = g:dracula_pro#palette.grey

let s:function     = g:dracula_pro#palette.function
let s:operator     = g:dracula_pro#palette.operator


let s:none      = ['NONE', 'NONE']

if has('nvim')
  for s:i in range(16)
    let g:terminal_color_{s:i} = g:dracula_pro#palette['color_' . s:i]
  endfor
endif

if has('terminal')
  let g:terminal_ansi_colors = []
  for s:i in range(16)
    call add(g:terminal_ansi_colors, g:dracula_pro#palette['color_' . s:i])
  endfor
endif
" }}}


" User Configuration: {{{
if !exists('g:dracula_bold')
  let g:dracula_bold = 1
endif

if !exists('g:dracula_italic')
  let g:dracula_italic = 1
endif

if !exists('g:dracula_underline')
  let g:dracula_underline = 1
endif

if !exists('g:dracula_undercurl') && g:dracula_underline != 0
  let g:dracula_undercurl = 1
endif

if !exists('g:dracula_inverse')
  let g:dracula_inverse = 1
endif

if !exists('g:dracula_colorterm')
  let g:dracula_colorterm = 1
endif
"}}}


" Script Helpers: {{{
let s:attrs = {
      \ 'bold': g:dracula_bold == 1 ? 'bold' : 0,
      \ 'italic': g:dracula_italic == 1 ? 'italic' : 0,
      \ 'underline': g:dracula_underline == 1 ? 'underline' : 0,
      \ 'undercurl': g:dracula_undercurl == 1 ? 'undercurl' : 0,
      \ 'inverse': g:dracula_inverse == 1 ? 'inverse' : 0,
      \}

function! s:h(scope, fg, ...) " bg, attr_list, special
  let l:fg = copy(a:fg)
  let l:bg = get(a:, 1, ['NONE', 'NONE'])

  let l:attr_list = filter(get(a:, 2, ['NONE']), 'type(v:val) == 1')
  let l:attrs = len(l:attr_list) > 0 ? join(l:attr_list, ',') : 'NONE'

  " Falls back to coloring foreground group on terminals because
  " nearly all do not support undercurl
  let l:special = get(a:, 3, ['NONE', 'NONE'])
  if l:special[0] !=# 'NONE' && l:fg[0] ==# 'NONE' && !has('gui_running')
    let l:fg[0] = l:special[0]
    let l:fg[1] = l:special[1]
  endif

  let l:hl_string = [
        \ 'highlight!', a:scope,
        \ 'guifg=' . l:fg[0], 'ctermfg=' . l:fg[1],
        \ 'guibg=' . l:bg[0], 'ctermbg=' . l:bg[1],
        \ 'gui=' . l:attrs, 'cterm=' . l:attrs,
        \ 'guisp=' . l:special[0],
        \]

  execute join(l:hl_string, ' ')
endfunction
"}}}


" Dracula Highlight Groups: {{{
call s:h('DraculaCyan', s:cyan)
call s:h('DraculaCyanItalic', s:cyan, s:none, [s:attrs.italic])

call s:h('DraculaLightGreen', s:light_green)

call s:h('DraculaSoftBlue', s:soft_blue)

call s:h('DraculaGrey', s:grey)

call s:h('DraculaGreen', s:green)
call s:h('DraculaGreenBold', s:green, s:none, [s:attrs.bold])
call s:h('DraculaGreenItalic', s:green, s:none, [s:attrs.italic])
call s:h('DraculaGreenItalicUnderline', s:green, s:none, [s:attrs.italic, s:attrs.underline])

call s:h('DraculaOrange', s:orange)
call s:h('DraculaOrangeBold', s:orange, s:none, [s:attrs.bold])
call s:h('DraculaOrangeItalic', s:orange, s:none, [s:attrs.italic])
call s:h('DraculaOrangeBoldItalic', s:orange, s:none, [s:attrs.bold, s:attrs.italic])
call s:h('DraculaOrangeInverse', s:bg, s:orange)

call s:h('DraculaPink', s:pink)
call s:h('DraculaPinkItalic', s:pink, s:none, [s:attrs.italic])

call s:h('DraculaPurple', s:purple)
call s:h('DraculaPurpleBold', s:purple, s:none, [s:attrs.bold])
call s:h('DraculaPurpleItalic', s:purple, s:none, [s:attrs.italic])

call s:h('DraculaRed', s:red)
call s:h('DraculaRedInverse', s:fg, s:red)

call s:h('DraculaYellow', s:yellow)
call s:h('DraculaYellowItalic', s:yellow, s:none, [s:attrs.italic])

call s:h('DraculaPurple', s:purple)
call s:h('DraculaSlateGrey', s:slate_grey)
""""""""""""

call s:h('DraculaBgLight', s:none, s:bglight)
call s:h('DraculaBgLighter', s:none, s:bglighter)
call s:h('DraculaBgDark', s:none, s:bgdark)
call s:h('DraculaBgDarker', s:none, s:bgdarker)

call s:h('DraculaFg', s:fg)
call s:h('DraculaFgBold', s:fg, s:none, [s:attrs.bold])
call s:h('DraculaFgUnderline', s:fg, s:none, [s:attrs.underline])
""""""""""""

call s:h('DraculaComment', s:comment)
call s:h('DraculaCommentBold', s:comment, s:none, [s:attrs.bold])

call s:h('DraculaSubtle', s:subtle)
call s:h('DraculaSelection', s:none, s:selection)

call s:h('LineNr', s:linenr)
call s:h('CursorLineNr', s:cursorlinenr)
call s:h('IncSearch', s:none, s:none, [s:attrs.inverse, s:attrs.italic])

call s:h('DraculaTodo', s:cyan, s:none, [s:attrs.bold])
call s:h('DraculaSearch', s:green, s:yellow, [s:attrs.inverse])

call s:h('DraculaFunction', s:function)

call s:h('DraculaBoundary', s:comment, s:bgdark)
call s:h('DraculaFolding', s:comment, s:bgfold)
call s:h('DraculaLink', s:cyan, s:none, [s:attrs.underline])

call s:h('DraculaError', s:red, s:none, [s:attrs.italic], s:red)
call s:h('DraculaErrorLine', s:none, s:none, [s:attrs.undercurl], s:red)
call s:h('DraculaWarnLine', s:none, s:none, [s:attrs.undercurl], s:orange)
call s:h('DraculaInfoLine', s:none, s:none, [s:attrs.undercurl], s:cyan)

call s:h('DraculaDiffAdd', s:light_green, s:none)
call s:h('DraculaDiffChange', s:yellow, s:none)
call s:h('DraculaDiffText', s:yellow, s:none)
call s:h('DraculaDiffDelete', s:red, s:none)

call s:h("LspDiagnosticsHint", s:none, s:none)
call s:h("LspDiagnosticsError", s:none, s:none)
call s:h("LspDiagnosticsWarning", s:none, s:none)
call s:h("LspDiagnosticsInfo", s:none, s:none)

call s:h("DiagnosticSignWarn", s:yellow, s:none)
call s:h("DiagnosticSignHint", s:cyan, s:none)
call s:h("DiagnosticSignError", s:red, s:none)
call s:h("DiagnosticSignInfo", s:light_green, s:none)

call s:h("DraculaNormalFloat", s:white, s:none)
call s:h("DraculaFloatBorder", s:slate_grey, s:none)
call s:h("DraculaFloatTitle", s:light_green, s:none)
call s:h("DraculaFloatFooter", s:cyan, s:none)
" }}}
" }}}


" User Interface: {{{
" Ref: https://neovim.io/doc/user/syntax.html#_13.-highlight-command
set background=dark

" Required as some plugins will overwrite
call s:h('Normal', s:fg, g:dracula_colorterm || has('gui_running') ? s:bg : s:none )

call s:h('SignColumn', s:comment)
call s:h('CursorLine', s:none, s:subtle)
call s:h('WildMenu', s:bg, s:purple, [s:attrs.bold])

call s:h('StatusLine', s:none, s:bglighter, [s:attrs.bold])
call s:h('StatusLineNC', s:none, s:bglight)
call s:h('StatusLineTerm', s:none, s:bglighter, [s:attrs.bold])
call s:h('StatusLineTermNC', s:none, s:bglight)

hi! link LineNr                    LineNr
hi! link CursorLineNr              CursorLineNr

hi! link Search                    DraculaSearch

hi! link ColorColumn               DraculaBgDark
hi! link CursorColumn              CursorBg

hi! link IncSearch                 IncSearch

hi! link MoreMsg                   DraculaFgBold
hi! link ErrorMsg                  DraculaError
hi! link WarningMsg                DraculaYellow
hi! link WarningMsg                DraculaOrangeItalic

hi! link WinSeparator              DraculaPink

hi! link FoldColumn                DraculaSubtle
hi! link Folded                    DraculaFolding

hi! link DiffAdd                   DraculaDiffAdd
hi! link DiffAdded                 DiffAdd
hi! link DiffChange                DraculaDiffChange
hi! link DiffDelete                DraculaDiffDelete
hi! link DiffRemoved               DiffDelete
hi! link DiffText                  DraculaDiffText
hi! link Directory                 DraculaPurpleBold

hi! link NonText                   DraculaSubtle
hi! link Pmenu                     DraculaBgDark
hi! link PmenuSbar                 DraculaBgDark
hi! link PmenuSel                  DraculaSelection
hi! link PmenuThumb                DraculaSelection
hi! link Question                  DraculaFgBold

hi! link TabLine                   DraculaBoundary
hi! link TabLineFill               DraculaBgDarker
hi! link TabLineSel                Normal
hi! link Title                     DraculaGreenBold
hi! link Visual                    DraculaSelection
hi! link VisualNOS                 Visual

hi! link VertSplit                 DraculaBoundary

hi! link LspDiagnosticsHint        LspDiagnosticsHint
hi! link LspDiagnosticsError       LspDiagnosticsError
hi! link LspDiagnosticsWarning     LspDiagnosticsWarning
hi! link LspDiagnosticsInfo        LspDiagnosticsInfo

hi! link DiagnosticSignWarn        DiagnosticSignWarn
hi! link DiagnosticSignHint        DiagnosticSignHint
hi! link DiagnosticSignError       DiagnosticSignError
hi! link DiagnosticSignInfo        DiagnosticSignInfo
" }}}


" Syntax: {{{
" Required as some plugins will overwrite
call s:h('MatchParent', s:green, s:none, [s:attrs.underline])
call s:h('Conceal', s:cyan, s:none)

" Neovim uses SpecialKey for escape characters only. Vim uses it for that, plus whitespace.
if has("nvim")
  hi! link SpecialKey DraculaRed

  hi! link LspDiagnosticsHint LspDiagnosticsHint
  hi! link LspDiagnosticsInfo LspDiagnosticsInfo
  hi! link LspDiagnosticsError LspDiagnosticsError
  hi! link LspDiagnosticsWarning LspDiagnosticsWarning

  hi! link DiagnosticSignWarn DiagnosticSignWarn
  hi! link DiagnosticSignHint DiagnosticSignHint
  hi! link DiagnosticSignError DiagnosticSignError
  hi! link DiagnosticSignInfo DiagnosticSignInfo

  hi! link LspDiagnosticsUnderline DraculaFgUnderline
  hi! link LspDiagnosticsUnderlineHint DraculaInfoLine
  hi! link LspDiagnosticsUnderlineError DraculaErrorLine
  hi! link LspDiagnosticsUnderlineWarning DraculaWarnLine
  hi! link LspDiagnosticsUnderlineInfo DraculaInfoLine
else
  hi! link SpecialKey DraculaSubtle
endif

hi! link Comment DraculaComment
hi! link Underlined DraculaFgUnderline
hi! link Todo DraculaTodo

hi! link Error DraculaError
hi! link SpellBad DraculaErrorLine
hi! link SpellLocal DraculaWarnLine
hi! link SpellCap DraculaInfoLine
hi! link SpellRare DraculaInfoLine

" Some dtypes not match with Python, etc.
hi! link Constant DraculaPurple
hi! link String DraculaYellow
hi! link Character DraculaPink
hi! link Number DraculaPurple
hi! link Boolean DraculaPurple
hi! link Float DraculaPurple

" Common to most languages
hi! link Identifier DraculaFg               " any variable name
hi! link Function DraculaFunction           " also method
hi! link Statement DraculaPink              " any statement (e.g. class in Python)
hi! link Conditional DraculaPink            " if, then, else, endif, switch, etc.
hi! link Repeat DraculaPink                 " for, do, while, etc.
hi! link Label DraculaPink                  " case, default, etc.
hi! link Operator DraculaPink               " sizeof, +, *, etc.
hi! link Keyword DraculaPink                " any other keyword
hi! link Exception DraculaPink              " try, catch, throw

" Mostly for C/ C++
hi! link PreProc DraculaPink
hi! link Include DraculaPink
hi! link Define DraculaPink
hi! link Macro DraculaPink
hi! link PreCondit DraculaPink
hi! link StorageClass DraculaPink
hi! link Structure DraculaPink
hi! link Typedef DraculaPink

hi! link Type DraculaPinkItalic

hi! link Delimiter DraculaFg

hi! link Special DraculaPink
hi! link SpecialComment DraculaCyanItalic
hi! link Tag DraculaCyan

hi! link helpHyperTextJump DraculaLink
hi! link helpCommand DraculaPurple
hi! link helpExample DraculaGreen
hi! link helpBacktick Special


hi! link NormalFloat DraculaNormalFloat
hi! link FloatBorder DraculaFloatBorder
hi! link FloatTitle   DraculaFloatTitle
hi! link FloatFooter DraculaFloatFooter
"}}}


" LSP Semantic Tokens & Java (IntelliJ): {{{
" Mirrors IntelliJ's "Dracula Pro (Van Helsing)" editor scheme
" (~/.config/JetBrains/<IDE>/colors/_@user_Dracula Pro _Van Helsing_.icls).
" The IntelliJ key each color comes from is noted on the right.
if has('nvim')
  call s:h('DraculaCommentItalic', s:comment, s:none, [s:attrs.italic])
  call s:h('DraculaOperator', s:operator)
  call s:h('DraculaStrikethrough', s:none, s:none, ['strikethrough'])

  " Semantic tokens, every language: IntelliJ's language-neutral DEFAULT_* keys {{{
  hi! link @lsp.type.class              DraculaCyan        " DEFAULT_CLASS_NAME
  hi! link @lsp.type.interface          DraculaCyan        " INTERFACE_NAME
  hi! link @lsp.type.enum               DraculaCyan        " ENUM_NAME (base: CLASS_NAME)
  hi! link @lsp.type.struct             DraculaCyan        " DEFAULT_CLASS_NAME
  hi! link @lsp.type.record             DraculaCyan        " DEFAULT_CLASS_NAME
  hi! link @lsp.type.type               DraculaCyan        " DEFAULT_CLASS_REFERENCE
  hi! link @lsp.type.typeParameter      DraculaCyan        " TYPE_PARAMETER_NAME
  hi! link @lsp.typemod.class.abstract  DraculaLightGreen  " ABSTRACT_CLASS_NAME

  hi! link @lsp.type.function           DraculaFunction    " DEFAULT_FUNCTION_DECLARATION / _CALL
  hi! link @lsp.type.method             DraculaFunction    " DEFAULT_FUNCTION_DECLARATION / _CALL
  hi! link @lsp.typemod.method.static   DraculaPurple      " DEFAULT_STATIC_METHOD
  hi! link @lsp.typemod.method.constructor DraculaCyan     " CONSTRUCTOR_DECLARATION / _CALL

  hi! link @lsp.type.property           DraculaFg          " DEFAULT_INSTANCE_FIELD
  hi! link @lsp.typemod.property.static DraculaPurple      " DEFAULT_STATIC_FIELD
  hi! link @lsp.type.recordComponent    DraculaFg          " DEFAULT_INSTANCE_FIELD
  hi! link @lsp.type.enumMember         DraculaPurpleBold  " STATIC_FINAL_FIELD
  hi! link LspStaticFinalField          DraculaPurpleBold  " STATIC_FINAL_FIELD (static + final, set from nvim config)

  hi! link @lsp.type.parameter          DraculaOrange      " DEFAULT_PARAMETER
  hi! link @lsp.type.variable           DraculaFg          " DEFAULT_LOCAL_VARIABLE
  hi! link @lsp.type.namespace          DraculaFg          " package names: plain identifiers

  hi! link @lsp.type.decorator          DraculaLightGreen  " DEFAULT_METADATA (jdtls: annotations)
  hi! link @lsp.type.annotationMember   DraculaCyan        " ANNOTATION_ATTRIBUTE_NAME

  hi! link @lsp.mod.deprecated          DraculaStrikethrough " DEPRECATED_ATTRIBUTES
  " }}}

  " Java only: tokens other languages' treesitter already colors well {{{
  hi! link @lsp.type.keyword.java       DraculaPink        " JAVA_KEYWORD
  hi! link @lsp.type.modifier.java      DraculaPink        " JAVA_KEYWORD
  hi! link @lsp.type.string.java        DraculaYellow      " DEFAULT_STRING
  hi! link @lsp.type.number.java        DraculaPurple      " DEFAULT_NUMBER
  hi! link @lsp.type.operator.java      DraculaOperator    " DEFAULT_OPERATION_SIGN
  hi! link @lsp.type.comment.java       DraculaComment     " DEFAULT_LINE_COMMENT
  hi! link @lsp.mod.documentation.java  DraculaCommentItalic " DEFAULT_DOC_COMMENT

  " Treesitter, shown before jdtls has analysed the file
  hi! link @keyword.java                DraculaPink        " JAVA_KEYWORD
  hi! link @keyword.modifier.java       DraculaPink
  hi! link @keyword.return.java         DraculaPink
  hi! link @keyword.conditional.java    DraculaPink
  hi! link @keyword.repeat.java         DraculaPink
  hi! link @keyword.exception.java      DraculaPink
  hi! link @keyword.import.java         DraculaPink
  hi! link @keyword.operator.java       DraculaPink        " new, instanceof
  hi! link @keyword.type.java           DraculaPink        " class, interface, enum, record
  hi! link @type.builtin.java           DraculaPink        " int, void...: keywords in IntelliJ
  hi! link @boolean.java                DraculaPink        " true / false
  hi! link @constant.builtin.java       DraculaPink        " null
  hi! link @variable.builtin.java       DraculaPink        " this, super

  hi! link @string.java                 DraculaYellow      " DEFAULT_STRING
  hi! link @character.java              DraculaYellow
  hi! link @string.escape.java          DraculaOrange      " DEFAULT_VALID_STRING_ESCAPE
  hi! link @number.java                 DraculaPurple      " DEFAULT_NUMBER
  hi! link @number.float.java           DraculaPurple

  hi! link @comment.java                DraculaComment     " DEFAULT_LINE_COMMENT
  hi! link @comment.documentation.java  DraculaCommentItalic " DEFAULT_DOC_COMMENT

  hi! link @operator.java               DraculaOperator    " DEFAULT_OPERATION_SIGN
  hi! link @punctuation.bracket.java    DraculaFg          " DEFAULT_BRACES / _PARENTHS
  hi! link @punctuation.delimiter.java  DraculaFg

  hi! link @type.java                   DraculaCyan        " DEFAULT_CLASS_NAME
  hi! link @constructor.java            DraculaCyan        " CONSTRUCTOR_CALL
  hi! link @attribute.java              DraculaLightGreen  " DEFAULT_METADATA
  hi! link @function.method.java        DraculaFunction
  hi! link @function.method.call.java   DraculaFunction
  hi! link @variable.parameter.java     DraculaOrange      " DEFAULT_PARAMETER
  hi! link @variable.member.java        DraculaFg          " DEFAULT_INSTANCE_FIELD
  hi! link @variable.java               DraculaFg          " DEFAULT_LOCAL_VARIABLE
  hi! link @constant.java               DraculaPurpleBold  " ALL_CAPS, usually static final
  hi! link @module.java                 DraculaFg          " package names
  " }}}

  " Dockerfile (IntelliJ), treesitter only: docker-language-server sends no semantic tokens for it {{{
  hi! link @keyword.dockerfile             DraculaPink        " DEFAULT_KEYWORD: FROM, RUN, COPY...
  hi! link @comment.dockerfile             DraculaComment     " DEFAULT_LINE_COMMENT
  hi! link @string.dockerfile              DraculaYellow      " DEFAULT_STRING, incl. ["exec", "form"]
  hi! link @number.dockerfile              DraculaPurple      " DEFAULT_NUMBER: EXPOSE ports
  hi! link @operator.dockerfile            DraculaFg          " only ":" / "@" in image:tag@digest: plain text
  hi! link @punctuation.special.dockerfile DraculaFg
  hi! link @label.dockerfile               DraculaPink        " heredoc markers (<<EOF ... EOF)
  " $VAR / ${VAR}, plus the names ARG/ENV declare: DOCKER_VARIABLE
  hi! link @variable.dockerfile            DraculaOrangeItalic
  hi! link @constant.dockerfile            DraculaOrangeItalic
  hi! link @property.dockerfile            DraculaOrangeItalic
  " }}}

  " Shell (RUN lines in a Dockerfile are parsed as bash; also .sh files, as in IntelliJ) {{{
  hi! link @function.call.bash             DraculaCyanItalic  " BASH.EXTERNAL_COMMAND: apt-get, pip...
  hi! link @function.builtin.bash          DraculaCyanItalic  " BASH.INTERNAL_COMMAND: cd, echo, export...
  hi! link @variable.parameter.bash        DraculaFg          " command arguments: plain text
  hi! link @operator.bash                  DraculaOperator    " DEFAULT_OPERATION_SIGN: &&, |, >...
  " }}}

  " YAML (IntelliJ): every YAML file, incl. docker compose, k8s, Helm values {{{
  " Key names and fallbacks read from IntelliJ's YAML plugin (org.jetbrains.yaml.YAMLHighlighter).
  " @string.quoted / @string.block come from the nvim config's queries/yaml/highlights.scm.
  hi! link @property.yaml                  DraculaCyan        " YAML_SCALAR_KEY
  hi! link @string.yaml                    DraculaPurple      " YAML_TEXT: plain values
  hi! link @number.yaml                    DraculaPurple      " YAML_TEXT: IntelliJ has no number type
  hi! link @boolean.yaml                   DraculaPurple      " YAML_TEXT
  hi! link @constant.builtin.yaml          DraculaPurple      " YAML_TEXT: null, ~
  hi! link @string.quoted.yaml             DraculaYellow      " YAML_SCALAR_(D)STRING -> DEFAULT_STRING
  hi! link @string.block.yaml              DraculaLightGreen  " YAML_SCALAR_LIST ("|") / YAML_SCALAR_VALUE (">")
  hi! link @label.yaml                     DraculaOrange      " YAML_ANCHOR: &anchor, *alias
  hi! link @type.yaml                      DraculaOrange      " YAML_ANCHOR: !!tags
  hi! link @comment.yaml                   DraculaCommentItalic " YAML_COMMENT -> DEFAULT_DOC_COMMENT
  hi! link @punctuation.delimiter.yaml     DraculaOperator    " YAML_SIGN: ":" "-" "," "?"
  hi! link @punctuation.bracket.yaml       DraculaOperator    " YAML_SIGN: [ ] { }
  hi! link @punctuation.special.yaml       DraculaOperator    " YAML_SIGN: --- ...
  " }}}

  " Python (PyCharm), treesitter: the PY.* keys of the same scheme {{{
  " @punctuation.bracket.round/square/curly, @variable.predefined and @function.predefined
  " come from the nvim config's queries/python/highlights.scm.
  call s:h('DraculaPyParenths', ['#FFF906', 226])       " PY.PARENTHS
  call s:h('DraculaPyBrackets', ['#36FFAC', 85])        " PY.BRACKETS
  call s:h('DraculaPyBraces', ['#737FFF', 105])         " PY.BRACES
  call s:h('DraculaPyFuncDef', s:orange, s:none, [s:attrs.bold]) " PY.FUNC_DEFINITION

  hi! link @keyword.python                    DraculaPink        " PY.KEYWORD
  hi! link @keyword.import.python             DraculaPink
  hi! link @keyword.function.python           DraculaPink
  hi! link @keyword.type.python               DraculaPink        " class
  hi! link @keyword.return.python             DraculaPink
  hi! link @keyword.conditional.python        DraculaPink
  hi! link @keyword.repeat.python             DraculaPink
  hi! link @keyword.exception.python          DraculaPink
  hi! link @keyword.operator.python           DraculaPink        " and, or, not, in, is
  hi! link @keyword.coroutine.python          DraculaPink        " async, await
  hi! link @boolean.python                    DraculaPink        " True / False are keywords in PyCharm
  hi! link @constant.builtin.python           DraculaPink        " None (dunders: @variable.predefined)

  hi! link @string.python                     DraculaYellow      " PY.STRING.U / PY.STRING.B
  hi! link @string.regexp.python              DraculaYellow
  hi! link @string.escape.python              DraculaOrange      " PY.VALID_STRING_ESCAPE
  hi! link @string.documentation.python       DraculaCommentItalic " PY.DOC_COMMENT -> DEFAULT_DOC_COMMENT
  hi! link @comment.python                    DraculaComment     " DEFAULT_LINE_COMMENT
  hi! link @number.python                     DraculaPurple      " PY.NUMBER
  hi! link @number.float.python               DraculaPurple

  hi! link @punctuation.special.python        DraculaOrange      " PY.FSTRING_FRAGMENT_BRACES / _COLON
  hi! link @function.macro.python             DraculaOrange      " PY.FSTRING_FRAGMENT_TYPE_CONVERSION: !r
  hi! link @operator.python                   DraculaOperator    " PY.OPERATION_SIGN
  hi! link @punctuation.delimiter.python      DraculaFg          " PY.COMMA / PY.DOT: plain
  hi! link @punctuation.bracket.python        DraculaFg
  hi! link @punctuation.bracket.round.python  DraculaPyParenths
  hi! link @punctuation.bracket.square.python DraculaPyBrackets
  hi! link @punctuation.bracket.curly.python  DraculaPyBraces

  hi! link @type.python                       DraculaCyan        " PY.CLASS_DEFINITION / PY.ANNOTATION
  hi! link @type.definition.python            DraculaCyan        " PY.CLASS_DEFINITION
  hi! link @type.builtin.python               DraculaPurple      " PY.BUILTIN_NAME: int, str...
  hi! link @function.builtin.python           DraculaPurple      " PY.BUILTIN_NAME: print, len...
  hi! link @module.builtin.python             DraculaPurple      " PY.BUILTIN_NAME

  hi! link @function.python                   DraculaPyFuncDef   " PY.FUNC_DEFINITION
  hi! link @function.method.python            DraculaPyFuncDef   " PY.FUNC_DEFINITION
  hi! link @function.predefined.python        DraculaCyan        " PY.PREDEFINED_DEFINITION: def __init__
  hi! link @variable.predefined.python        DraculaCyan        " PY.PREDEFINED_USAGE: __name__
  hi! link @function.call.python              DraculaFunction    " PY.FUNCTION_CALL
  hi! link @function.method.call.python       DraculaFunction    " PY.METHOD_CALL
  hi! link @constructor.python                DraculaFunction    " PY.FUNCTION_CALL: Point(...)

  hi! link @attribute.python                  DraculaLightGreen  " PY.DECORATOR
  hi! link @attribute.builtin.python          DraculaLightGreen  " PY.DECORATOR: @staticmethod

  hi! link @variable.builtin.python           DraculaPurple      " PY.SELF_PARAMETER: self, cls
  hi! link @variable.parameter.python         DraculaOrange      " PY.PARAMETER / PY.KEYWORD_ARGUMENT
  hi! link @variable.python                   DraculaFg          " DEFAULT_LOCAL_VARIABLE
  hi! link @variable.member.python            DraculaFg          " attributes: plain
  hi! link @module.python                     DraculaFg          " module names: plain
  hi! link @constant.python                   DraculaFg          " ALL_CAPS: PyCharm has no constant color
  " }}}
endif
" }}}

" vim: fdm=marker ts=2 sts=2 sw=2 fdl=0 et:
