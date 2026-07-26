# 02 — 命令参考

Vim 插件本身不注册任何用户命令，所有功能通过文件类型检测、语法文件和缩进脚本自动启用。本章列出与 Kaula 文件相关的常用 Vim 内置命令和按键，便于快速查阅。

## 文件类型相关

| 命令 | 说明 |
|---|---|
| `:set filetype=kaula` | 手动将当前缓冲区设为 Kaula 文件类型（一般由 `ftdetect` 自动完成） |
| `:filetype on` | 启用文件类型检测（通常在 `vimrc` 中配置） |
| `:filetype plugin indent on` | 同时启用文件类型插件和缩进脚本 |

## 语法高亮相关

| 命令 | 说明 |
|---|---|
| `:syntax on` | 启用语法高亮（通常在 `vimrc` 中配置） |
| `:syntax off` | 关闭语法高亮 |
| `:set syntax=kaula` | 手动切换到 Kaula 语法（一般由 `filetype` 自动设置） |
| `:syn list kaulaSOR` | 列出 `kaulaSOR` 组的所有关键字（如 `let`、`spawn`、`release`） |
| `:highlight link kaulaSOR ErrorMsg` | 临时将 SOR 关键字链接到 `ErrorMsg` 高亮组（调试用） |

## 折叠相关

| 命令 / 按键 | 说明 |
|---|---|
| `:set foldmethod=syntax` | 启用基于语法的折叠（推荐） |
| `:set foldmethod=manual` | 改为手动折叠 |
| `zc` | 关闭当前折叠 |
| `zo` | 打开当前折叠 |
| `za` | 切换当前折叠 |
| `zR` | 打开所有折叠 |
| `zM` | 关闭所有折叠 |
| `zj` / `zk` | 移动到下 / 上一个折叠 |
| `[z` / `]z` | 跳到当前折叠的开头 / 结尾 |

## 缩进相关

| 命令 / 按键 | 说明 |
|---|---|
| `:set indentexpr=GetKaulaIndent()` | 启用 Kaula 自动缩进（由 `indent/kaula.vim` 自动设置） |
| `==` | 自动缩进当前行 |
| `=ap` | 自动缩进当前段落 |
| `gg=G` | 自动缩进整个文件 |
| `<<` / `>>` | 减 / 增一级缩进 |
| `Ctrl+F`（插入模式） | 强制重新计算当前行缩进（`!^F` 触发键） |

## 注释切换

Vim 插件未单独绑定注释命令，但 Kaula 同时支持 `//` 与 `#` 行注释。可使用以下任一方式：

```vim
" 1. 使用内置快捷键（依赖 filetype 插件）
" 注释切换键为 Ctrl+/ 或 <Leader>c<space>（视配置而定）

" 2. 通过 vimrc 自定义
nnoremap <buffer> <C-/> :s/^\(\s*\)/\1\/\/ /<CR>
```

> 注意：`#[...]` 是属性而非注释，语法文件已通过 `#\(\[\)\@!.*$` 排除这种情况。

## 与外部工具配合

以下命令不包含在插件中，但常用于 Kaula 开发：

| 命令 | 说明 |
|---|---|
| `:!kaulac %` | 在 shell 中编译当前文件（`%` 代表当前文件名） |
| `:!kaulac --sor %` | 启用 SOR 模式编译 |
| `:!kaulafmt %` | 调用 `kaulafmt` 格式化当前文件 |
| `:%!kaulafmt` | 用 `kaulafmt` 替换当前缓冲区内容 |
| `:make` | 调用 `makeprg`（可在 `vimrc` 中设为 `kaulac`） |
| `:copen` | 打开 quickfix 窗口查看编译错误 |
