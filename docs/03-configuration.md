# 03 — 配置项

插件不定义任何 `g:kaula_*` 配置变量。所有选项通过 `setlocal` 在缓冲区局部设置，无需用户配置。

## 自动设置的选项

以下选项由插件在打开 `*.kl` 文件时自动设置：

| 选项 | 值 | 设置位置 | 说明 |
|---|---|---|---|
| `filetype` | `kaula` | `ftdetect/kaula.vim` | 文件类型检测 |
| `indentexpr` | `GetKaulaIndent()` | `indent/kaula.vim` | 缩进表达式 |
| `indentkeys` | `0{,0},0),0],!^F,o,O,e,0=else,0=case,0=default` | `indent/kaula.vim` | 触发缩进重新计算的按键 |
| `iskeyword` | 追加 `_` | `syntax/kaula.vim` | 将下划线纳入关键词字符 |
| `b:did_indent` | `1` | `indent/kaula.vim` | 防重入标记 |
| `b:current_syntax` | `kaula` | `syntax/kaula.vim` | 当前语法标记 |

## 详细说明

### `filetype`

由 [ftdetect/kaula.vim](../ftdetect/kaula.vim) 设置：

```vim
au BufRead,BufNewFile *.kl set filetype=kaula
```

- 触发事件：`BufRead`、`BufNewFile`
- 匹配模式：`*.kl`
- 设置后会自动触发 `syntax/kaula.vim` 和 `indent/kaula.vim` 的加载

### `indentexpr`

由 [indent/kaula.vim](../indent/kaula.vim) 设置：

```vim
setlocal indentexpr=GetKaulaIndent()
```

- 指向 `GetKaulaIndent()` 函数
- 该函数基于上一非空行和当前行内容计算缩进
- 当此选项非空时，优先于 `autoindent`、`smartindent`、`cindent` 生效

### `indentkeys`

由 [indent/kaula.vim](../indent/kaula.vim) 设置：

```vim
setlocal indentkeys=0{,0},0),0],!^F,o,O,e,0=else,0=case,0=default
```

触发键含义：

| 键 | 说明 |
|---|---|
| `0{` | 行首输入 `{` |
| `0}` | 行首输入 `}` |
| `0)` | 行首输入 `)` |
| `0]` | 行首输入 `]` |
| `!^F` | 插入模式按 `Ctrl+F` |
| `o` | 在下方新开一行 |
| `O` | 在上方新开一行 |
| `e` | 输入 `else`、`case`、`default` 的 `e` |
| `0=else` | 行首输入 `else` |
| `0=case` | 行首输入 `case` |
| `0=default` | 行首输入 `default` |

### `iskeyword`

由 [syntax/kaula.vim](../syntax/kaula.vim) 设置：

```vim
setlocal iskeyword+=_
```

- 将下划线 `_` 追加到关键词字符集
- 影响 `w`、`b`、`e` 等移动命令和 `*`、`#` 搜索
- 使 `i32_x`、`print_char` 等被视为单个单词

### `b:did_indent`

由 [indent/kaula.vim](../indent/kaula.vim) 设置：

```vim
let b:did_indent = 1
```

- 防止缩进脚本重复加载

### `b:current_syntax`

由 [syntax/kaula.vim](../syntax/kaula.vim) 设置：

```vim
let b:current_syntax = "kaula"
```

- 防止语法脚本重复加载
- 标记当前缓冲区已加载 Kaula 语法
