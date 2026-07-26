" indent/kaula.vim — indent for Kaula
" Maintainer: GuYang17
" Last Change: 2026-07-26

if exists("b:did_indent") | finish | endif
let b:did_indent = 1

setlocal indentexpr=GetKaulaIndent()
setlocal indentkeys=0{,0},0),0],!^F,o,O,e,0=else,0=case,0=default

if exists("*GetKaulaIndent") | finish | endif

function! GetKaulaIndent()
    let lnum = v:lnum
    let pnum = prevnonblank(lnum - 1)
    if pnum == 0 | return 0 | endif

    let ind = indent(pnum)
    let pline = getline(pnum)
    let cline = getline(lnum)

    " Increase indent after lines ending with { or ->
    if pline =~ '{\s*$' || pline =~ '->\s*$'
        let ind += &sw
    endif

    " Decrease indent for current line starting with }
    if cline =~ '^\s*}'
        let ind -= &sw
    endif

    " Align else/case/default with the corresponding if/switch
    if cline =~ '^\s*\<\%(else\|case\|default\)\>'
        let ind -= &sw
    endif

    " Increase indent after lines ending with else/case/default (possible colon or brace)
    if pline =~ '\<\%(else\|case\|default\)\s*\%(:\s*$\|{\s*$\)'
                \ || pline =~ '}\s*else\s*{'
        let ind += &sw
    endif

    " Increase indent for unclosed parentheses or brackets on previous line
    if pline =~ '([^)]*$' || pline =~ '\[[^]]*$'
        let ind += &sw
    endif

    " Decrease indent if current line starts with ) or ]
    if cline =~ '^\s*[)\]]'
        let ind -= &sw
    endif

    return ind
endfunction