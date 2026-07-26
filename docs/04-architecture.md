# 04 — 架构与开发

本文档介绍 Kaula Vim 插件的源码结构、加载机制、扩展点和开发流程。

## 源码结构

```
Kaula_for_Vim/
├── ftdetect/
│   └── kaula.vim              # 文件类型检测：*.kl → filetype=kaula
├── indent/
│   └── kaula.vim              # 缩进脚本：GetKaulaIndent()
├── syntax/
│   └── kaula.vim              # 语法高亮：syntax / highlight / fold
├── docs/                      # 本目录，详细文档
├── LICENSE                    # MIT 许可
└── README.md                  # 主入口文档
```

## 加载机制

Vim 在 `:filetype plugin indent on` 之后，会按以下顺序处理 Kaula 文件：

```
打开 *.kl 文件
   │
   ▼
1. ftdetect/kaula.vim
      BufRead / BufNewFile *.kl → set filetype=kaula
   │
   ▼
2. filetype=kaula 触发
   │
   ├──► syntax/kaula.vim
   │      - 设置 iskeyword+=_
   │      - 定义 syntax region/match/keyword
   │      - 定义 kaulaBlock 折叠区域
   │      - highlight link 各语法组
   │      - 设置 b:current_syntax = "kaula"
   │
   └──► indent/kaula.vim
          - 检查 b:did_indent 防重入
          - setlocal indentexpr=GetKaulaIndent()
          - setlocal indentkeys=...
          - 定义 GetKaulaIndent() 函数
```

## 模块依赖关系

```
ftdetect/kaula.vim
        │
        ▼ (设置 filetype=kaula)
   ┌────┴────┐
   ▼         ▼
syntax/    indent/
kaula.vim  kaula.vim
   │         │
   │         └── 独立的 GetKaulaIndent() 函数
   │
   └── 独立的 syntax / highlight 定义
```

> Vim 的三个脚本彼此独立，不存在显式依赖关系。它们由 Vim 运行时按文件类型统一调度。

## 入口点

### `ftdetect/kaula.vim`
通过自动命令在 `BufRead` / `BufNewFile` 时识别 `*.kl` 扩展名：

```vim
au BufRead,BufNewFile *.kl set filetype=kaula
```

### `syntax/kaula.vim`
入口为对 `b:current_syntax` 的检查，避免重复加载：

```vim
if exists("b:current_syntax")
    finish
endif
" ... 定义所有语法组和链接 ...
let b:current_syntax = "kaula"
```

### `indent/kaula.vim`
入口为 `b:did_indent` 防重入检查，并暴露 `GetKaulaIndent()` 函数：

```vim
if exists("b:did_indent") | finish | endif
let b:did_indent = 1

setlocal indentexpr=GetKaulaIndent()
setlocal indentkeys=0{,0},0),0],!^F,o,O,e,0=else,0=case,0=default

if exists("*GetKaulaIndent") | finish | endif
function! GetKaulaIndent()
    " ...
endfunction
```

## 关键模块说明

### `syntax/kaula.vim`

- **关键字组**：按用途分为 `kaulaConditional` / `kaulaRepeat` / `kaulaStatement` / `kaulaDeclaration` / `kaulaModifier` / `kaulaSOR` / `kaulaOther`
- **类型组**：`kaulaType`（基础类型）与 `kaulaSupportType`（i8–i64 等定宽整数和 Kaula 类型别名）
- **内置函数**：`kaulaBuiltin`，链接到 `Function`
- **属性区域**：`kaulaAttributeRegion` 包裹 `#[...]`，内部含 `kaulaAttribute`、`kaulaAttributeComma`、`kaulaAttributeColon`、`kaulaAttributeDelim`
- **注释**：`//` 与 `#` 行注释；通过 `#\(\[\)\@!.*$` 排除 `#[...]` 属性
- **字符串/字符**：含转义字符 `kaulaStringEscape` / `kaulaCharEscape`
- **数字**：十进制、十六进制 `0x`、八进制 `0o`、二进制 `0b`、浮点
- **导入**：`kaulaImport` 匹配 `import` 后的模块路径，`kaulaModuleAccess` 匹配 `std.xxx` 形式的标准库模块
- **声明**：`kaulaVarDecl` 识别类型后的变量名，`kaulaExternDecl` 识别 `extern` 声明，`kaulaFunctionDecl` / `kaulaFunctionParams` / `kaulaFunctionCall` 识别函数定义和调用
- **折叠**：`kaulaBlock` 是覆盖 `{ ... }` 的 `transparent` 折叠区域

### `indent/kaula.vim`

- **入口检查**：`b:did_indent`、`*GetKaulaIndent` 防止重复定义
- **触发键**：`indentkeys` 配置 `{`、`}`、`)`、`]`、`o`、`O`、`e`、`!^F`、`else`、`case`、`default`
- **算法**：基于上一非空行的内容判断是否增加缩进，基于当前行首字符判断是否减少缩进
- **单位**：使用 `&sw`（`shiftwidth`）作为缩进步长

## 开发流程

### 环境要求
- Vim 8.0+ 或 Neovim 0.3+
- 启用文件类型检测（`:filetype plugin indent on`）
- 启用语法高亮（`:syntax on`）

### 本地测试

将仓库 clone 到 Vim 的 `pack` 目录即可：

```bash
# Vim8 packages 方式
git clone https://github.com/NOVAzhe/Kaula_for_Vim ~/.vim/pack/plugins/start/Kaula_for_Vim
```

开发期间可用 `:packadd` 直接加载未启用插件，或用 `:source` 重新加载单个脚本：

```vim
" 修改 syntax/kaula.vim 后重新加载
:source ~/.vim/pack/plugins/start/Kaula_for_Vim/syntax/kaula.vim

" 修改 indent/kaula.vim 后重新加载
" 需要先清除防重入标记
:unlet! b:did_indent
:source ~/.vim/pack/plugins/start/Kaula_for_Vim/indent/kaula.vim
```

### 调试语法高亮

```vim
" 查看光标处所属的语法组
:echo synIDattr(synID(line('.'), col('.'), 1), 'name')

" 列出某个语法组的所有匹配
:syntax list kaulaSOR

" 临时修改高亮便于调试
:highlight kaulaSOR ctermfg=red ctermbg=yellow
```

### 调试缩进

```vim
" 查看当前行的缩进计算结果
:echo GetKaulaIndent()

" 查看相关选项
:setlocal indentexpr? indentkeys?
:setlocal sw? ts? et?
```

## 添加新功能

### 1. 添加新的语法关键字

在 [syntax/kaula.vim](../syntax/kaula.vim) 中找到对应分组，追加新关键字：

```vim
" 例：新增关键字 `co_await`
syntax keyword kaulaOther co_await
```

### 2. 添加新的语法组

定义新的 `syntax` + `highlight link`：

```vim
" 在 syntax/kaula.vim 中追加
syntax keyword kaulaMacro macro_name
highlight link kaulaMacro Macro
```

### 3. 添加 `ftplugin` 目录

如果需要绑定按键或缓冲区局部命令，新建 `ftplugin/kaula.vim`：

```vim
" ftplugin/kaula.vim
if exists("b:did_ftplugin")
    finish
endif
let b:did_ftplugin = 1

" 缓冲区局部按键映射
nnoremap <buffer> <F5> :!kaulac %<CR>
nnoremap <buffer> <F6> :!kaulac % && ./%:r<CR>

" 编译器设置（便于 :make 调用）
setlocal makeprg=kaulac\ %
setlocal errorformat=%f:%l:%c:\ %m
```

### 4. 添加代码片段

可借助 [vim-vsnip](https://github.com/hrsh7th/vim-vsnip) 或 [UltiSnips](https://github.com/SirVer/ultisnips) 等插件，在 `UltiSnips/kaula.snippets` 或 `vsnip/kaula.json` 中定义代码片段。

### 5. 集成编译器诊断

推荐使用 [ALE](https://github.com/dense-analysis/ale)：

```vim
" vimrc 中
let g:ale_linters = {'kaula': ['kaulac']}
let g:ale_kaula_kaulac_options = '--check'
```

## 与编译器的集成

Vim 插件本身不直接调用编译器，但提供了与以下工具配合的入口点：

### `kaulac`（编译器）
- 路径：`kaula/kaula-compiler/cmd/kaulac/kaulac.exe`
- 用于：
  - `:make` 编译当前文件（需配置 `makeprg`）
  - `:!kaulac %` 手动编译
  - `--check` 选项可配合 ALE 进行静态诊断
  - `--sourcemap` 选项生成 `.map.json`（用于源码映射）

### `kaulafmt`（格式化工具）
- 路径：`kaula/kaula-compiler/cmd/kaulafmt/kaulafmt.exe`
- 用于格式化代码：
  ```vim
  " 替换当前缓冲区为格式化结果
  :%!kaulafmt
  ```
- 可通过 `formatprg` 集成 `gq` 操作：
  ```vim
  autocmd FileType kaula setlocal formatprg=kaulafmt
  ```

## 贡献指南

参见根目录 [README.md](../README.md) 的「贡献」一节。也可在 [GuYang17/kaula.vim](https://github.com/GuYang17/kaula.vim) 中提交 PR，可能会被优先处理。

新增功能时建议：

1. 修改对应的 `syntax/` / `indent/` / `ftdetect/` / `ftplugin/` 文件
2. 更新本文档的 [01-features.md](01-features.md) 添加功能说明
3. 如新增按键或命令，更新 [02-commands.md](02-commands.md)
4. 如新增可配置项，更新 [03-configuration.md](03-configuration.md)
5. 在根目录 [README.md](../README.md) 简述变更（如有必要）

## 发布

Vim 插件无需打包发布流程，提交到 GitHub 后用户即可通过各插件管理器（vim-plug、Vundle、Pathogen、dein.vim、NeoBundle、Vim8 packages）安装：

```vim
" vim-plug
Plug 'NOVAzhe/Kaula_for_Vim'

" Vundle
Plugin 'NOVAzhe/Kaula_for_Vim'

" dein.vim
call dein#add('NOVAzhe/Kaula_for_Vim')
```

详见 [README.md](../README.md) 的「安装」章节。
