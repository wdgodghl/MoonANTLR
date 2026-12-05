# 申报功能验收清单

本清单对应申报书的具体功能及验收条件。嵌入的 Java/C# 正文按申报方案迁移为
MoonBit 绑定，不宣称自动翻译任意宿主程序。

验收版本为 `0.2.3`，工具链固定为 `moonc 1.0.0-rc1+3c0520448`。
`tools/check_toolchain.py` 在 CI 中拒绝低于 `1.0.0-rc1` 的编译器。
完整测试清单由 `moon test --outline` 提取；每个目标的实际执行数量、失败数、工具链与 Git 提交由 CI 的 `final-acceptance` 工件记录。示例、CLI 与浏览器编辑器继续由 CI 执行。
安装与发布版本可通过 `moon view wdgodghl/moonantlr@0.2.3` 核对。

| 申报内容 | 实现与验证入口 |
| --- | --- |
| JSON 结构及带行列错误 | `generated/json`、`inspect/report.mbt`、`tests/oracle_test.mbt`；运行 `moon run cmd/main` |
| Visitor 按优先级求值 | `generated/typed`、`examples/typed`、`tests/typed_test.mbt`；运行 `moon run examples/typed` |
| 含引号、换行的 CSV | `csv/read.mbt`、`generated/csv`、`csv/read_test.mbt`；运行 `moon run examples/csv` |
| DSL 到 AST | `examples/editor/editor.mbt` 的 `expression_ast`、`analyze` 与编辑器应用测试 |
| WebAssembly 编辑器及错误后继续 | `examples/editor` 展示树、AST、行列诊断及恢复语句；CI 执行 `tools/check_editor.mjs` |
| 固定 C# 6 宿主迁移 | 固定来源的原始语法与 Java 基类；`csharp` 实现 33 个辅助入口与 3 个内联 Token 索引谓词，逐项映射见 `CSHARP_MIGRATION.md` |
| C# 条件编译、属性、插值及隔离 | 39 个 Java 输入对照、19 个恢复对照、39 个辅助方法快照；全部 8 个 Lexer 动作、22 个预处理动作，以及实例隔离应用测试 |
| 原生代码生成目标 | `tools/codegen` 与 `generate_target.py`；`check_target.py` 验证实际 CLI、组合/拆分语法、ATN 等价与 Listener/Visitor 开关 |
| 生成入口与 EOF 末项 | `recognition_oracle.py` 重建 Java 参考；逐输入对照 Token、生成严格入口和 `recognize` 恢复入口；完整测试清单纳入四目标门禁 |
| 规则参数、返回值、局部属性 | 属性元数据、类型化记录、`RuleFrame`、`RuleSemantics`；独立调用及左递归作用域的 Java 逐层快照 |
| 即时动作及上下文谓词 | `parse_default` 实际路径执行；动态 `lookahead`；源码解析入口转发 `LexerContextPredicate` |
| SLL/LL/精确歧义 | 三种预测模式；17 个原始诊断用例逐项比较决策、区间、分支、精确性、诊断原文及 DFA 输出 |
| 默认恢复及错误节点 | 插入、删除、上下文同步、连续错误；比较完整错误树、Token 区间、行列、剩余 Token 及动作偏移 |
| 关闭解析树构建 | `build_tree=false` 不产生子树与错误节点；独立保留标签及源区间；两端实际应用 `notBuildParseTree` |
| 生命周期及异常 | 保留 init、after、finally、catch 源码；34 个独立 Java 对照检查初始化失败、动作失败、处理器失败、嵌套退出、异常替换与恢复树 |
| 动态控制与上下文观察 | `ParserControl` 支持动作中切换预测、树构建和 Bail 策略；14 个独立 Java 用例检查中止、动态树、规则 start/stop 及空规则边界 |
| 原始宿主输出 | 357 个描述用例全部比较原始 stdout；Token 字符串、属性、文本、树、监听器、谓词观察、Parser/Lexer DFA 从实际运行状态计算；未知动作使生成失败 |
| 上游分类及四目标 | 原 13 类 350 项加 Performance 7 项，共 14 类 357 个固定描述用例；CI 分别检查、构建、测试 wasm、wasm-gc、JS、native；参考任务从原始语法重新生成并拒绝差异 |
| 扩展兼容性差分 | 1227 个独立 Java 对照，涵盖三种预测模式、Lexer 边界、组合谓词与参数；语法哈希、种子与复现见 `COMPATIBILITY_DIFFERENTIAL.md` |
| 来源与许可证 | `THIRD_PARTY_NOTICES.md`、BSD-3-Clause/EPL-1.0 许可及语法声明；C# 派生部分保留 EPL-1.0 |
| 生成与发布的声明保留 | 原生插件及桥接入口保留源语法头部声明和同目录许可文件；CI 对实际 Mooncakes ZIP 检查完整许可、C# 版权头，并验证缺失或截断声明会失败 |

## 原始配置与比较边界

`conformance/manifest.json` 逐例记录原始标志、树构建设置和预测模式。未知标志导致生成失败。
SLL、LL 与关闭树构建均设置两端运行时，不能用默认配置的成功代替验收。

`showDFA`、`showDiagnosticErrors` 均实际执行：前者比较词法 DFA 转储，后者比较完整预测事件
和诊断。语法中的 `dumpDFA` 动作比较 Parser DFA 转储。全部原始 stdout 逐字比较，Java
参考 stdout/stderr 也必须与固定描述文件一致。语料包含 Performance 类回归输入，不声明硬件耗时等价，也不包含所有 Java runtime
内部单元测试，也不构成对任意未知语法和宿主代码的形式化等价证明。

复现命令及固定工具版本见 `VERIFICATION.md` 和 CI。生成工具验证官方 JAR 哈希；用例
排序跨平台一致；临时参考产物不进入仓库。

C# 异常专项比较 58 个固定输入的 Token、原始索引、完整动作顺序、成功及失败动作状态、条件栈、属性帧、树、诊断位置和终止类型。复现及九条验收证据见 `FINAL_ACCEPTANCE.md`。
