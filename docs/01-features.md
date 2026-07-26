# 01 — 功能概览

Kaula Vim 插件为 `.kl` 文件提供基础语言支持。所有功能基于 Kaula 编译器的实际语法实现。

## 1. 文件类型检测

详见 [ftdetect/kaula.vim](../ftdetect/kaula.vim)。

- 打开或新建 `*.kl` 文件时自动设置 `filetype=kaula`
- 触发事件：`BufRead`、`BufNewFile`
- 无需手动 `:set ft=kaula`

## 2. 语法高亮

详见 [syntax/kaula.vim](../syntax/kaula.vim)。

支持 Kaula 核心语法与 SOR 扩展语法。

### 高亮分组

| 语法组 | 链接到 | 说明 |
|---|---|---|
| `kaulaConditional` | `Conditional` | `if`、`else`、`switch`、`case`、`default`、`match` |
| `kaulaRepeat` | `Repeat` | `while`、`for` |
| `kaulaStatement` | `Statement` | `return`、`break`、`continue` |
| `kaulaDeclaration` | `Keyword` | `fn`、`struct`、`class`、`interface`、`implements`、`constructor`、`type`、`auto`、`enum`、`static`、`const` |
| `kaulaModifier` | `Keyword` | `pub`、`import`、`export`、`package`、`self`、`nonlocal`、`extern` |
| `kaulaSOR` | `Special` | `let`、`spawn`、`owned`、`release`、`yield`、`extract` |
| `kaulaOther` | `Keyword` | `vo`、`spend`、`call`、`task`、`async`、`prefix`、`tree`、`object` |
| `kaulaType` | `Type` | `int`、`float`、`double`、`bool`、`char`、`string`、`void` |
| `kaulaSupportType` | `Type` | `i8`–`i64`、`u8`–`u64`、`f32`、`f64`、`KString`、`File`、`bool_t`、`char_t`、`ptr` |
| `kaulaBuiltin` | `Function` | `println`、`print`、`print_char`、`sizeof`、`alignof`、`offsetof`、`comptime` 等 |
| `kaulaConstant` | `Constant` | `true`、`false`、`null` |
| `kaulaComment` | `Comment` | `//` 行注释与 `#` 行注释（排除 `#[...]` 属性） |
| `kaulaString` / `kaulaChar` | `String` / `Character` | 字符串与字符字面量，含转义 |
| `kaulaNumber` | `Number` | 十进制、十六进制、八进制、二进制、浮点 |
| `kaulaAttribute` | `Label` | `#[sor]`、`#[inline]`、`#[packed]` 等属性名 |
| `kaulaAttributeDelim` | `Delimiter` | `#[` 与 `]` |
| `kaulaOperator` | `Operator` | `==`、`!=`、`=>`、`->`、`::`、`<`、`>` 等 |
| `kaulaPunctuation` | `Delimiter` | `;`、`,`、`:` |
| `kaulaFunctionDecl` | `Function` | 函数声明名 |
| `kaulaFunctionCall` | `Function` | 函数调用名 |
| `kaulaImport` | `Include` | `import` 后的模块路径 |
| `kaulaModuleAccess` | `Include` | `std.io`、`std.string` 等标准库模块路径 |
| `kaulaVarDecl` | `Identifier` | 类型声明后的变量名 |
| `kaulaExternDecl` | `Identifier` | `extern` 声明的符号名 |

### 折叠

- 基于 `{` / `}` 块的语法折叠
- 启用方式：`:set foldmethod=syntax`
- 折叠区域由 `kaulaBlock` 定义，覆盖整个 `{ ... }` 块

## 3. 自动缩进

详见 [indent/kaula.vim](../indent/kaula.vim)。

通过 `indentexpr` 实现基于 Kaula 语法的智能缩进。

### 缩进规则

| 触发场景 | 行为 |
|---|---|
| 上一行以 `{` 或 `->` 结尾 | 增加一级缩进 |
| 当前行以 `}` 开头 | 减少一级缩进 |
| 当前行以 `else` / `case` / `default` 开头 | 与对应的 `if` / `switch` 对齐 |
| 上一行是 `else:` / `case:` / `default:` / `} else {` | 增加一级缩进 |
| 上一行有未闭合的 `(` 或 `[` | 增加一级缩进 |
| 当前行以 `)` 或 `]` 开头 | 减少一级缩进 |

### 缩进触发键

通过 `indentkeys` 配置，以下按键会触发缩进重新计算：

- `{`、`}`、`)`、`]`
- `o`（在下方新开一行）
- `O`（在上方新开一行）
- `e`（输入完 `else`、`case`、`default` 的 `e` 时）
- `!^F`（`Ctrl+F`，插入模式强制重新缩进）

## 4. 高级语言服务

插件提供基础编辑体验。高级语言服务能力（智能补全、类型提示、诊断、定义跳转等）推荐配合外部工具补齐：

| 能力 | 推荐工具 |
|---|---|
| 智能补全 / 类型提示 | LSP 客户端（如 `coc.nvim`、`nvim-lspconfig`） |
| 编译器诊断 | ALE、Syntastic 或 LSP 诊断 |
| 定义跳转 / 引用查找 | `ctags`、`gtags` 或 LSP |
| 代码格式化 | `kaulafmt`（可配置 `formatprg`） |
| 编译 / 运行 | `makeprg` + `:make` |

详见 [04 — 架构与开发](04-architecture.md)。
