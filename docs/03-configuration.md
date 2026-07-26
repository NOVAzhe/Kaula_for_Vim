# 03 — 配置项

Kaula Vim 插件本身不定义任何 `g:kaula_*` 配置变量，所有行为通过 Vim 标准选项控制。本章列出与 Kaula 编辑体验相关的关键选项，建议在 `vimrc` 或 `ftplugin/kaula.vim` 中配置。

## 配置项总览

| 选项 | 类型 | 默认值 | 说明 |
|---|---|---|---|
| `filetype` | string | `kaula` | 由 `ftdetect` 自动设置 |
| `syntax` | string | `kaula` | 由 `filetype` 联动设置 |
| `foldmethod` | string | `manual` | 推荐设为 `syntax` |
| `shiftwidth` | number | `8` | 推荐设为 `4` |
| `tabstop` | number | `8` | 推荐设为 `4` |
| `expandtab` | boolean | `false` | 推荐开启，将 Tab 转为空格 |
| `autoindent` | boolean | `false` | 推荐开启 |
| `smartindent` | boolean | `false` | 可选；Kaula 已自带 `indentexpr` |
| `cindent` | boolean | `false` | 可选；与 Kaula 的 `indentexpr` 冲突，不建议启用 |
| `indentexpr` | string | `GetKaulaIndent()` | 由 `indent/kaula.vim` 自动设置 |
| `iskeyword` | string | `@,48-57,_,...` | 已追加 `_`，保证 `i32_x` 等被视为单个词 |
| `commentstring` | string | `/*%s*/` | 推荐设为 `//%s` |

## 详细说明

### `filetype`
当前缓冲区的文件类型。`ftdetect/kaula.vim` 在 `BufRead` / `BufNewFile` 时自动设置为 `kaula`。

- 一旦设置，会触发 `syntax/kaula.vim`、`indent/kaula.vim`、`ftplugin/kaula.vim`（若存在）
- 可通过 `:set filetype?` 查看当前值

**示例：**
```vim
" 手动指定（一般不需要）
:set filetype=kaula
```

### `foldmethod`
折叠方式。Kaula 语法文件中定义了 `kaulaBlock` 折叠区域，但默认 `foldmethod=manual` 不会启用它。

**示例：**
```vim
:set foldmethod=syntax
:set foldlevel=1   " 默认展开第一层
```

### `shiftwidth` / `tabstop` / `expandtab`
缩进宽度相关。Kaula 仓库的示例代码使用 4 空格缩进，建议统一配置。

**示例：**
```vim
set shiftwidth=4
set tabstop=4
set expandtab
```

### `indentexpr`
由 `indent/kaula.vim` 自动设置为 `GetKaulaIndent()`。当此选项非空时，会优先于 `autoindent`、`smartindent`、`cindent` 生效。

- 检查当前值：`:set indentexpr?`
- 临时禁用：`:set indentexpr=`
- 重新启用：`:set indentexpr=GetKaulaIndent()`

**示例：**
```vim
" 仅对 Kaula 文件启用 Kaula 缩进（已经自动处理，这里仅作演示）
autocmd FileType kaula setlocal indentexpr=GetKaulaIndent()
```

### `iskeyword`
影响 `w`、`b`、`e` 等移动命令和 `*`、`#` 搜索范围。`syntax/kaula.vim` 通过 `setlocal iskeyword+=_` 把下划线纳入关键词字符，因此 `i32_x` 会被视为一个单词。

- 检查当前值：`:set iskeyword?`

**示例：**
```vim
" 还原默认（不推荐）
:setlocal iskeyword-=_
```

### `commentstring`
注释格式字符串，影响 `gc`（注释切换）等插件的行为。Kaula 支持 `//` 行注释，但 Vim 默认值为 C 风格的 `/*%s*/`，建议显式改为行注释。

**示例：**
```vim
autocmd FileType kaula setlocal commentstring=//\ %s
```

### `makeprg`
调用 `:make` 时执行的命令。设为 `kaulac` 后可在 quickfix 窗口查看编译错误。

**示例：**
```vim
autocmd FileType kaula setlocal makeprg=kaulac\ %
```

## 推荐配置示例

将以下内容写入 `~/.vim/ftplugin/kaula.vim`（或 `~/.config/nvim/ftplugin/kaula.vim`）：

```vim
" 03 — Kaula 文件类型配置
setlocal shiftwidth=4
setlocal tabstop=4
setlocal expandtab
setlocal autoindent
setlocal foldmethod=syntax
setlocal foldlevel=1
setlocal commentstring=//\ %s
setlocal makeprg=kaulac\ %

" 等效于 vimrc 中的 autocmd 写法：
" autocmd FileType kaula setlocal shiftwidth=4 tabstop=4 expandtab
"             \ foldmethod=syntax foldlevel=1
"             \ commentstring=//\ %s makeprg=kaulac\ %
```

## 完整 `vimrc` 示例

```vim
" 通用设置
filetype plugin indent on
syntax on

" Kaula 专用
autocmd FileType kaula setlocal shiftwidth=4 tabstop=4 expandtab
autocmd FileType kaula setlocal foldmethod=syntax foldlevel=1
autocmd FileType kaula setlocal commentstring=//\ %s
autocmd FileType kaula setlocal makeprg=kaulac\ %

" 可选：将 kaulac 错误格式匹配到 quickfix
autocmd FileType kaula setlocal errorformat=%f:%l:%c:\ %m
```
