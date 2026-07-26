" Vim syntax file for Kaula language
" Based on kaula.tmLanguage.json + kaula-sor.tmLanguage.json
" Language: Kaula
" Maintainer: GuYang17
" Last Change: 2026-07-26

if exists("b:current_syntax")
    finish
endif

syntax case match
setlocal iskeyword+=_

" ---- Folding ----
syntax region kaulaBlock start="{" end="}" fold transparent

" ---- Keywords ----
syntax keyword kaulaConditional if else switch case default match
syntax keyword kaulaRepeat while for in
syntax keyword kaulaStatement return break continue

syntax keyword kaulaDeclaration fn struct class interface implements
syntax keyword kaulaDeclaration constructor type auto enum static const

syntax keyword kaulaModifier pub import export package self nonlocal extern

syntax keyword kaulaSOR let spawn owned release yield extract

syntax keyword kaulaOther vo spend call task async prefix tree object

" ---- Types ----
syntax keyword kaulaType int float double bool char string void

syntax keyword kaulaSupportType i8 i16 i32 i64 u8 u16 u32 u64
syntax keyword kaulaSupportType f32 f64 KString File bool_t char_t ptr

" ---- Builtins ----
syntax keyword kaulaBuiltin println print print_char print_int print_float
syntax keyword kaulaBuiltin print_bool read_char read_int read_float read_bool
syntax keyword kaulaBuiltin read_line read_string sizeof alignof offsetof
syntax keyword kaulaBuiltin comptime type_name field_count field_name
syntax keyword kaulaBuiltin field_type type_kind

syntax keyword kaulaConstant true false null

" ---- Comments ----
syntax match kaulaComment /\/\/.*$/
syntax match kaulaComment /#\(\[\)\@!.*$/

" ---- Strings & characters ----
syntax region kaulaString start=/"/ end=/"/ oneline contains=kaulaStringEscape
syntax match kaulaStringEscape /\\[ntr\\"0]/ contained

syntax region kaulaChar start=/'/ end=/'/ oneline contains=kaulaCharEscape
syntax match kaulaCharEscape /\\[nrt\\"'0]/ contained

" ---- Numbers ----
syntax match kaulaNumber /\<0[xX][0-9a-fA-F]\+\>/
syntax match kaulaNumber /\<0[oO][0-7]\+\>/
syntax match kaulaNumber /\<0[bB][01]\+\>/
syntax match kaulaNumber /\<[0-9][0-9]*\.[0-9]\+\([eE][+\-]\?[0-9]\+\)\?\>/
syntax match kaulaNumber /\<[0-9]\+\>/

" ---- Attributes #[...] ----
syntax region kaulaAttributeRegion matchgroup=kaulaAttributeDelim
    \ start=/#\[/ end=/]/
    \ contains=kaulaAttribute,kaulaString,kaulaNumber,kaulaAttributeComma,kaulaAttributeColon
syntax keyword kaulaAttribute sor inline no_kmm prefix tree root
syntax keyword kaulaAttribute prefix_tree naked section weak deprecated
syntax keyword kaulaAttribute asm packed aligned volatile test
syntax keyword kaulaAttribute volatile_load volatile_store atomic_load
syntax keyword kaulaAttribute atomic_store atomic_cas atomic_faa fence
syntax keyword kaulaAttribute contained
syntax match kaulaAttributeComma /,/ contained
syntax match kaulaAttributeColon /:/ contained

" ---- Operators ----
syntax match kaulaOperator /==/
syntax match kaulaOperator /!=/
syntax match kaulaOperator /<=/
syntax match kaulaOperator />=/
syntax match kaulaOperator /&&/
syntax match kaulaOperator /||/
syntax match kaulaOperator /<</
syntax match kaulaOperator />>/
syntax match kaulaOperator /=>/
syntax match kaulaOperator /->/
syntax match kaulaOperator /::/
syntax match kaulaOperator /</
syntax match kaulaOperator />/
syntax match kaulaOperator /&/
syntax match kaulaOperator /\^/
syntax match kaulaOperator /+/
syntax match kaulaOperator /-/
syntax match kaulaOperator /\*/
syntax match kaulaOperator /\//
syntax match kaulaOperator /%/
syntax match kaulaOperator /=/
syntax match kaulaOperator /\$/
syntax match kaulaOperator /@/
syntax match kaulaOperator /[?]/
syntax match kaulaOperator /\./
syntax match kaulaOperator /!/

" ---- Punctuation ----
syntax match kaulaPunctuation /;/
syntax match kaulaPunctuation /,/
syntax match kaulaPunctuation /:/

" ---- Imports ----
syntax match kaulaImport /\<import\s\+\zs[a-zA-Z_][a-zA-Z0-9_.]*\>/
    \ contains=kaulaModifier
highlight link kaulaImport Include

" Module access (std.xxx)
syntax match kaulaModuleAccess /\<std\.\(io\|string\|memory\|format\|container\|math\|time\|system\|vo\|prefix\|task\|concurrent\|error\|base\|windows\|syscall\|async\|i18n\|gui\|web\|json\|crypto\|net\|obj\|logging\|testing\|toml\|xml\)\>/
highlight link kaulaModuleAccess Include

" ---- Variable & extern declarations ----
syntax match kaulaVarDecl /\<\%(int\|float\|double\|bool\|char\|string\|void\|i8\|i16\|i32\|i64\|u8\|u16\|u32\|u64\|f32\|f64\|KString\|File\|bool_t\|char_t\|ptr\|auto\|nonlocal\|const\|static\|extern\)\>\s\+\%(\*\s*\)\?\zs[a-zA-Z_][a-zA-Z0-9_]*\>/
    \ contains=kaulaType,kaulaSupportType,kaulaModifier
highlight link kaulaVarDecl Identifier

syntax match kaulaExternDecl /\<extern\s\+\zs[a-zA-Z_][a-zA-Z0-9_]*\ze\s*\%(:\s*[a-zA-Z_*][a-zA-Z0-9_*]*\)\?/
    \ contains=kaulaModifier
highlight link kaulaExternDecl Identifier

" ---- Function declarations with parameter region ----
syntax region kaulaFunctionParams matchgroup=kaulaParens
    \ start='(' end=')' contained
    \ contains=kaulaType,kaulaSupportType,kaulaOperator,kaulaModifier,kaulaDeclaration,kaulaPunctuation
    \ transparent

syntax match kaulaFunctionDecl
    \ /\<\%(extern\s\+\)\?fn\s\+\zs[a-zA-Z_][a-zA-Z0-9_]*\ze\s*\%(<[^>]*>\)\?\s*(\@=/
    \ nextgroup=kaulaFunctionParams skipwhite

highlight link kaulaFunctionDecl Function
highlight link kaulaParens Delimiter

" ---- Generic function call (foo()) ----
syntax match kaulaFunctionCall /\<[a-zA-Z_][a-zA-Z0-9_]*\ze\s*(/
highlight link kaulaFunctionCall Function

" ---- Highlight links ----
highlight link kaulaConditional Conditional
highlight link kaulaRepeat Repeat
highlight link kaulaStatement Statement
highlight link kaulaDeclaration Keyword
highlight link kaulaModifier Keyword
highlight link kaulaSOR Special
highlight link kaulaOther Keyword
highlight link kaulaType Type
highlight link kaulaSupportType Type
highlight link kaulaBuiltin Function
highlight link kaulaConstant Constant
highlight link kaulaComment Comment
highlight link kaulaString String
highlight link kaulaChar Character
highlight link kaulaStringEscape SpecialChar
highlight link kaulaCharEscape SpecialChar
highlight link kaulaNumber Number
highlight link kaulaAttributeRegion PreProc
highlight link kaulaAttribute Label
highlight link kaulaAttributeComma Delimiter
highlight link kaulaAttributeColon Delimiter
highlight link kaulaAttributeDelim Delimiter
highlight link kaulaOperator Operator
highlight link kaulaPunctuation Delimiter

let b:current_syntax = "kaula"