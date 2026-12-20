# A small compiler with Flex, Bison, and LLVM

This project builds a compiler in C, starting with a Flex scanner. The current scanner reads source text from standard input and prints a label for each token it recognizes. The next milestone is a Bison parser for arithmetic expressions, followed by LLVM code generation.


## Recognized tokens

| Input | Printed label | Example |
|---|---|---|
| Keywords | `IF`, `ELSE`, `PRINT` | `if`, `else`, `print` |
| Integer | `INTEGER` | `42` |
| Decimal with digits on both sides of the point | `FLOAT` | `12.5` |
| Identifier starting with a letter or underscore | `IDENTIFIER` | `_count2` |
| Equals sign | `EQL` | `=` |
| Arithmetic operators | `ADD`, `SUB`, `MUL`, `DIV` | `+`, `-`, `*`, `/` |
| Parentheses | `LPREN`, `RPREN` | `(`, `)` |

Unmatched characters produce `INVALID`.Newlines are echoed. The input `9AJ` produces `INTEGER` followed by `IDENTIFIER` because the scanner matches `9` and `AJ` separately.

## Planned compiler stages

1. **Flex to Bison** — Skip whitespace and have the scanner return token kinds and values to the parser.
2. **Parsing** — Build an abstract syntax tree that captures operator precedence and parentheses. For example, `2 + 3 * 4` should group as `2 + (3 * 4)`.
3. **Code generation** — Add a `return` statement and emit LLVM IR. The first end-to-end goal is to compile `return 2 + 3 * 4;` into an executable that exits with status 14.
