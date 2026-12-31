# MoonANTLR

[![CI](https://github.com/wdgodghl/MoonANTLR/actions/workflows/ci.yml/badge.svg)](https://github.com/wdgodghl/MoonANTLR/actions/workflows/ci.yml)

**MoonBit runtime and tooling for ANTLR4 grammars.**

MoonANTLR 面向 ANTLR4 的 MoonBit 代码生成目标与运行时：让 `.g4` 语法能够在 MoonBit 原生程序和 WebAssembly 中复用，为语言工具、配置处理和 DSL 提供解析基础。

项目已打通 ANTLR 4.13.2 序列化 ATN → MoonBit 语法模块 → 词法分析与解析树的执行链路，提供 JSON、算术、CSV、词法模式、左递归与决策预测语法的 Java 对照测试，以及可运行的算术求值、CSV 字段提取和 JSON 报告工具。运行时完全使用 MoonBit；Java 和 Python 仅用于生成语法数据和参考测试。

## 当前能力

- 检查并读取 ANTLR serialized ATN version 4 整数格式。
- 基于 ATN 的最长词法匹配、规则优先级、fragment 调用及跳过空白。
- 有界自适应预测：SLL 模拟、共享返回上下文、冲突后的全上下文回退与 DFA 缓存。
- 直接左递归、优先级谓词、左右结合性、完整输入检查与解析树输出。
- 原生 `-Dlanguage=MoonBit` 插件，生成 Lexer、Parser 和各规则的解析入口。
- 按语法生成类型化上下文、元素/列表标签与分支标签访问，以及 Visitor／Listener。
- Unicode 标量位置、带行列信息的错误以及可配置执行预算。
- 官方 ANTLR Java 目标对照用例，比较解析树与每个 Token 的类型、文本及位置；数量见 `tests/oracle-manifest.json`。
- 支持独立 lexer/parser 语法、词法模式切换、MORE、隐藏通道及 Token 类型重映射。
- 畸形 ATN、错误输入和不支持特性的回归测试。
- 带通道筛选和安全游标操作的 Token 流、可读错误诊断和通用树折叠接口。

预测按共享工作预算逐 Token 前瞻，支持 SLL／LL 冲突选择、上下文谓词、左递归属性帧、即时动作、规则生命周期和默认错误恢复。已迁移 ANTLR 4.13.2 原有 13 类 350 项及 Performance 类 7 项，共 357 个官方静态描述用例，逐项比较 Java 的 Token、树、诊断、动作及属性。宿主语言正文仍需绑定等义 MoonBit 实现。验证范围见[上游对照说明](conformance/README.md)和[架构说明](docs/ARCHITECTURE.md)。

## 安装与运行

Mooncakes 模块为 `wdgodghl/moonantlr`。本次验收版本为 **0.2.4**，安装时明确指定版本：

```sh
moon add wdgodghl/moonantlr@0.2.4
```

0.2.4 将验收工具链升级至 rc3，保留 0.2.3 的公开接口。四个后端都运行完整测试，并额外以 Release 模式验证九项应用与接口用例。

0.2.3 修复 EOF 末项词法竞争、缺失末项恢复及生成入口谓词失败后的错误回溯，并补齐拆分语法的 Lexer 宿主回调转发。
申报范围、实际入口与验证路径见[核对表](docs/SUBMISSION_AUDIT.md)。

需要 MoonBit 编译器 **1.0.0-rc3 或更新版本**。CI 固定使用 **1.0.0-rc3+59b6157b9**，检查、构建和测试 wasm、wasm-gc、JS、native 四个目标。也可从源码运行：

工具链安装方式见 [MoonBit 官方下载页](https://www.moonbitlang.com/download)。

```sh
git clone https://github.com/wdgodghl/MoonANTLR.git
cd MoonANTLR
moon version --all
moon update
moon check --deny-warn
moon build --deny-warn
moon test --deny-warn
moon run cmd/main
```

示例依次解析 JSON 文档和 `1 + 2 * (3 - 4)`，输出带规则名称的 S-expression。克隆后即可运行，不需要 Java 或 Python，也不需要下载 ANTLR 工具。

下游使用场景：

```sh
moon run examples/evaluate
moon run examples/csv
moon run examples/typed
moon run cmd/inspect -- arithmetic '1+2*3'
moon run cmd/inspect -- json --file './config.json'
```

`cmd/inspect` 接受 `json`、`arithmetic`、`modes` 或 `csv`。可直接传源文本，或通过
`--file` 读取 UTF-8 文件。读取失败返回 `file_error`，语法错误包含行列位置。
业务解析失败时输出 `ok: false` 和诊断对象；进程退出码不用于表示该报告的业务状态。
CSV 示例保留空字段，支持引号内换行和双引号转义；空源没有记录，末尾换行不额外生成记录。

其他目标：

```sh
moon test --target wasm-gc --deny-warn
moon test --target js --deny-warn
moon test --target native --deny-warn
```

JS 目标需要 Node.js；native 目标需要对应平台的 C 工具链。

## C# 真实语法迁移

`wdgodghl/moonantlr/csharp` 提供原版 C# Lexer、Parser 和预处理语法的
MoonBit 宿主实现。支持条件编译过滤、插值字符串状态、上下文谓词与
包含隐藏通道的 Token 索引判断。运行 `moon run examples/csharp`。
39 个 Java 对照输入、19 个恢复对照及 39 个内部状态快照比较 Token、预处理返回值、解析树、错误位置和辅助方法状态，详见
[C# 迁移记录](docs/CSHARP_MIGRATION.md)。这些派生组件采用 EPL-1.0。

## 浏览器示例

在仓库根目录运行 `moon build examples/editor --target wasm-gc` 和
`python -m http.server 8000`，然后用支持 WebAssembly JS String Builtins 的浏览器打开
`http://localhost:8000/examples/editor/`。示例展示赋值 DSL 的解析树、AST 和行列诊断。
输入 `x=1; = = = ; y=2` 可观察错误后仍保留的语句。

## 库接口

安装依赖后，在可执行包的 `moon.pkg` 中导入 JSON 语法模块：

```moonbit
import {
  "wdgodghl/moonantlr/generated/json",
}

pkgtype(kind: "executable")
```

将以下代码保存为同一目录下的 `main.mbt`：

```moonbit
fn main {
  try {
    let grammar = @json.grammar()
    let input = "{\"ready\":true}"
    let tokens = grammar.tokenize(input)
    println(tokens.length())
    let tree = grammar.parse(input)
    println(tree.to_sexpr())
  } catch {
    error => {
      println(error.to_repr().to_string())
      panic()
    }
  }
}
```

在该目录运行 `moon check --deny-warn` 和 `moon run . --deny-warn`。第一行输出 Token 数量（含 EOF），第二行输出解析树。更多示例见 [cmd/main](cmd/main)，运行时公开接口见 [pkg.generated.mbti](pkg.generated.mbti)。

## 生成语法模块

原生目标接受组合语法，或使用 `--lexer` 指定独立词法语法。准备 Python 3.10+、JDK 17+ 和官方 [antlr-4.13.2-complete.jar](https://www.antlr.org/download/antlr-4.13.2-complete.jar)：

```sh
python tools/generate_target.py grammars/Typed.g4 --output generated/typed --jar /path/to/antlr-4.13.2-complete.jar
moon fmt
moon run examples/typed
```

输出 `result = 9` 和 `numbers: 1, 2, 3`。工具校验 JAR 的 SHA-256，构建 MoonBitTarget 插件，并调用 ANTLR 标准入口。可通过 `--java`、`--javac` 指定工具路径，生成物不含本地绝对路径。直接使用插件、类型化 API 与回调示例见[生成接口说明](docs/GENERATED_API.md)。

原有 `tools/generate.py` 保留为轻量 `.interp` 桥接，用于运行时对照和畸形数据测试。

## 后续方向

可选后续工作包括更多真实语法与性能度量。当前固定语料、C# 异常输入、四目标执行及线上发布包的验收证据见[最终验收报告](docs/FINAL_ACCEPTANCE.md)；未解释差异和未执行用例会使验收门禁失败。

## 文档与来源

- [生成的类型接口与遍历示例](docs/GENERATED_API.md)
- [架构与功能边界](docs/ARCHITECTURE.md)
- [ANTLR4 兼容矩阵与计划交付](docs/ANTLR_COMPATIBILITY.md)
- [ANTLR 4.13.2 完整兼容目标与验收](docs/ANTLR_CONFORMANCE.md)
- [C# 真实语法迁移案例与接入成本](docs/CSHARP_MIGRATION.md)
- [最终验收报告与独立发布包验证](docs/FINAL_ACCEPTANCE.md)
- [验证与测试重现](docs/VERIFICATION.md)
- [申报功能逐项验收清单](docs/DELIVERY_CHECKLIST.md)
- [ANTLR 4.13.2](https://github.com/antlr/antlr4/tree/4.13.2)
- [ANTLR 新语言目标开发指南](https://github.com/antlr/antlr4/blob/dev/doc/creating-a-language-target.md)

## 许可证

核心组件采用 BSD-3-Clause，C# 派生组件采用 EPL-1.0。项目代码版权归 `wdgodghl`，上游代码与参考来源保留其原有版权。详见 [LICENSE](LICENSE) 和 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

两个生成入口均保留语法开头的注释，并将语法文件同目录的 LICENSE、COPYING、NOTICE 等文件原样复制到输出的 `licenses/<语法名称>/`；原生目标也保留被导入语法的声明。复制生成结果时应同时携带这些文件。工具不会推断未提供的许可证，也不会自动收集父目录中的声明文件；此类来源需要补充核对。将应用编译为独立 JS、WASM 或二进制分发时，还应随产品附带 MoonANTLR 及实际链接依赖的许可证。CI 使用 `python tools/check_distribution.py --self-test` 检查实际发布 ZIP，拒绝缺失或改动的声明。
