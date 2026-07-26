# 01 — 功能概览

Kaula Vim 插件为 `.kl` 文件提供基础语言支持。所有功能基于 Kaula 编译器的实际语法实现。

## 1. 文件类型检测

详见 [ftdetect/kaula.vim](../ftdetect/kaula.vim)。

- 打开或新建 `*.kl` 文件时自动设置 `filetype=kaula`
- 触发事件：`BufRead`、`BufNewFile`

## 2. 语法高亮

详见 [syntax/kaula.vim](../syntax/kaula.vim)。

支持 Kaula 核心语法与 SOR 扩展语法。

### 高亮分组

下表列出 `syntax/kaula.vim` 中定义的所有语法组，与代码一一对应：

| 语法组 | 链接到 | 说明 |
|---|---|---|
| `kaulaBlock` | （无，transparent） | `{ ... }` 块折叠区域 |
| `kaulaConditional` | `Conditional` | `if`、`else`、`switch`、`case`、`default`、`match` |
| `kaulaRepeat` | `Repeat` | `while`、`for`、`in` |
| `kaulaStatement` | `Statement` | `return`、`break`、`continue` |
| `kaulaDeclaration` | `Keyword` | `fn`、`struct`、`class`、`interface`、`implements`、`constructor`、`type`、`auto`、`enum`、`static`、`const` |
| `kaulaModifier` | `Keyword` | `pub`、`import`、`export`、`package`、`self`、`nonlocal`、`extern` |
| `kaulaSOR` | `Special` | `let`、`spawn`、`owned`、`release`、`yield`、`extract` |
| `kaulaOther` | `Keyword` | `vo`、`spend`、`call`、`task`、`async`、`prefix`、`tree`、`object` |
| `kaulaType` | `Type` | `int`、`float`、`double`、`bool`、`char`、`string`、`void` |
| `kaulaSupportType` | `Type` | `i8`、`i16`、`i32`、`i64`、`u8`、`u16`、`u32`、`u64`、`f32`、`f64`、`KString`、`File`、`bool_t`、`char_t`、`ptr` |
| `kaulaBuiltin` | `Function` | `println`、`print`、`print_char`、`print_int`、`print_float`、`print_bool`、`read_char`、`read_int`、`read_float`、`read_bool`、`read_line`、`read_string`、`sizeof`、`alignof`、`offsetof`、`comptime`、`type_name`、`field_count`、`field_name`、`field_type`、`type_kind` |
| `kaulaConstant` | `Constant` | `true`、`false`、`null` |
| `kaulaComment` | `Comment` | `//` 行注释与 `#` 行注释（排除 `#[...]` 属性） |
| `kaulaString` | `String` | 字符串字面量 `"..."` |
| `kaulaStringEscape` | `SpecialChar` | 字符串转义字符 `\n`、`\t`、`\r`、`\\`、`\"`、`\0`（contained） |
| `kaulaChar` | `Character` | 字符字面量 `'...'` |
| `kaulaCharEscape` | `SpecialChar` | 字符转义字符 `\n`、`\t`、`\r`、`\\`、`\"`、`\'`、`\0`（contained） |
| `kaulaNumber` | `Number` | 十进制、十六进制 `0x`、八进制 `0o`、二进制 `0b`、浮点 |
| `kaulaAttributeRegion` | `PreProc` | `#[...]` 属性区域 |
| `kaulaAttributeDelim` | `Delimiter` | `#[` 与 `]`（matchgroup） |
| `kaulaAttribute` | `Label` | 属性名（contained）：`sor`、`inline`、`no_kmm`、`prefix`、`tree`、`root`、`prefix_tree`、`naked`、`section`、`weak`、`deprecated`、`asm`、`packed`、`aligned`、`volatile`、`test`、`volatile_load`、`volatile_store`、`atomic_load`、`atomic_store`、`atomic_cas`、`atomic_faa`、`fence` |
| `kaulaAttributeComma` | `Delimiter` | 属性中的 `,`（contained） |
| `kaulaAttributeColon` | `Delimiter` | 属性中的 `:`（contained） |
| `kaulaOperator` | `Operator` | `==`、`!=`、`<=`、`>=`、`&&`、`||`、`<<`、`>>`、`=>`、`->`、`::`、`<`、`>`、`&`、`^`、`+`、`-`、`*`、`/`、`%`、`=`、`$`、`@`、`?`、`.`、`!` |
| `kaulaPunctuation` | `Delimiter` | `;`、`,`、`:` |
| `kaulaImport` | `Include` | `import` 后的模块路径 |
| `kaulaModuleAccess` | `Include` | `std.` 后的标准库模块：`io`、`string`、`memory`、`format`、`container`、`math`、`time`、`system`、`vo`、`prefix`、`task`、`concurrent`、`error`、`base`、`windows`、`syscall`、`async`、`i18n`、`gui`、`web`、`json`、`crypto`、`net`、`obj`、`logging`、`testing`、`toml`、`xml` |
| `kaulaVarDecl` | `Identifier` | 类型声明后的变量名 |
| `kaulaExternDecl` | `Identifier` | `extern` 声明的符号名 |
| `kaulaFunctionParams` | （transparent） | 函数参数区域 `(...)`，matchgroup 为 `kaulaParens` |
| `kaulaParens` | `Delimiter` | 函数参数区域的 `(` 与 `)` |
| `kaulaFunctionDecl` | `Function` | 函数声明名 |
| `kaulaFunctionCall` | `Function` | 函数调用名 |

### 其他设置

- `syntax case match`：大小写敏感匹配
- `setlocal iskeyword+=_`：将下划线纳入关键词字符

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
| 当前行以 `else` / `case` / `default` 开头 | 减少一级缩进（与对应的 `if` / `switch` 对齐） |
| 上一行以 `else:` / `case:` / `default:` 结尾，或以 `else {` / `case {` / `default {` 结尾 | 增加一级缩进 |
| 上一行为 `} else {` | 增加一级缩进 |
| 上一行有未闭合的 `(` 或 `[` | 增加一级缩进 |
| 当前行以 `)` 或 `]` 开头 | 减少一级缩进 |

### 缩进触发键

通过 `indentkeys` 配置，以下按键会触发缩进重新计算：

- `{`、`}`、`)`、`]`
- `o`（在下方新开一行）
- `O`（在上方新开一行）
- `e`（输入完 `else`、`case`、`default` 的 `e` 时）
- `!^F`（`Ctrl+F`，插入模式强制重新缩进）
