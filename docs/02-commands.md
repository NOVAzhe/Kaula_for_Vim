# 02 — 命令参考

Vim 插件不注册任何用户命令。所有功能通过文件类型检测、语法文件和缩进脚本自动启用。

## 插件自动设置

打开 `*.kl` 文件时，插件按以下顺序自动设置缓冲区局部选项：

### 1. 文件类型检测（ftdetect）

```
au BufRead,BufNewFile *.kl set filetype=kaula
```

触发条件：`BufRead`、`BufNewFile` 事件，匹配 `*.kl` 文件名。

### 2. 语法高亮（syntax）

设置 `filetype=kaula` 后，Vim 自动加载 `syntax/kaula.vim`，该脚本执行：

- `syntax case match`：大小写敏感匹配
- `setlocal iskeyword+=_`：将下划线纳入关键词字符
- 定义所有语法组（详见 [01 — 功能概览](01-features.md) 的高亮分组表）
- 设置 `b:current_syntax = "kaula"`

### 3. 自动缩进（indent）

设置 `filetype=kaula` 后，Vim 自动加载 `indent/kaula.vim`，该脚本执行：

- 设置 `b:did_indent = 1`（防重入）
- `setlocal indentexpr=GetKaulaIndent()`
- `setlocal indentkeys=0{,0},0),0],!^F,o,O,e,0=else,0=case,0=default`
- 定义 `GetKaulaIndent()` 函数

## 用户操作

插件本身不提供命令，但用户需手动执行以下操作启用折叠功能：

```vim
:set foldmethod=syntax
```

此命令在 [README.md](../README.md) 中说明。
