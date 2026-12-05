# 原申报范围与验收证据

原申报范围保持不变：以 ANTLR 4.13.2 Java 目标为参照，等义迁移宿主正文后保留语法及运行行为。下表记录实现和执行路径；通过状态来自同一提交的 CI 工件，不能以测试数量代替兼容性结论。

| 申报内容 | 实现 | 执行证据 |
| --- | --- | --- |
| MoonBit 原生和 WebAssembly 应用 | MoonBit ATN、Lexer、Parser；原生 `MoonBitTarget` 生成器 | 四目标 check/build/test；`check_target.py` 的组合／拆分语法及命令选项验证 |
| JSON 文档、结构及行列错误 | `generated/json`、`inspect`、`diagnostic.mbt` | Java JSON 对照、CLI 检查、外部发布包 JSON／恢复测试 |
| 公式 Visitor 与优先级 | `evaluate`、`generated/typed`、`generated/precedence` | Java 算术／优先级／左递归对照，运行示例和发布包 Visitor 测试 |
| CSV 引号、换行和字段 | `csv`、`generated/csv` | Java CSV 对照，示例和发布包跨行／双引号测试 |
| DSL 到 AST | `examples/editor/editor.mbt` 的 `expression_ast`、`analyze`，生成规则及元素标签 | `check_editor.mjs` 的 AST 断言、typed 测试及标签回调差分 |
| 网页编辑器的树、AST、错误及恢复 | `examples/editor`、`inspect` | wasm-gc 构建和 `check_editor.mjs`，连续语句恢复对照 |
| C# 6 原始三语法及宿主迁移 | `csharp`、`generated/csharp`、`generated/csharp_preprocessor` | 固定 Git blob；33 个辅助入口及 3 个 Token 索引谓词见 `CSHARP_MIGRATION.md`；正常、恢复、属性、状态和 58 项边界 Java 对照 |
| 参数、返回值、局部属性及隔离 | `semantic.mbt`、`RuleFrame`、生成属性元数据及 `recognize(..., semantics=...)` | 官方属性用例，C# nullable 帧、semantic 测试、生成入口绑定／重复调用测试 |
| 即时动作、谓词及异常终止 | committed Parser、生成 `recognize`、Lexer 胜出路径动作 | 官方动作／语义谓词、生命周期／异常、C# 宿主异常状态、EOF 动作及生成入口失败谓词对照 |
| SLL／LL 预测、上下文与优先级 | `adaptive_prediction.mbt`、`prediction_context.mbt`，生成严格入口采用 committed 决策 | 官方 FullContextParsing、ParserExec、LeftRecursion、Performance；三预测模式差分及生成入口回归 |
| 默认恢复及错误节点 | `default_parser.mbt`；生成 `recognize` 返回诊断、错误树及帧 | 官方及扩展恢复、C# 恢复；缺失末项的插入／EOF 与 Listener 顺序对照 |
| 上游分类及四目标验收 | 全部 14 类 357 个固定官方描述、全部原有扩展及生成入口回归 | `acceptance.py inventory/reference/target/gate`，核对实际执行、skipped、源提交及日志哈希 |
| 原始及派生代码许可证 | BSD-3-Clause、ANTLR 原始声明、C# EPL-1.0 | 实际 Mooncakes ZIP 的许可证与源文件核验，外部临时工程四目标运行 |

## 0.2.3 兼容性修复

- EOF Lexer 竞争：相同字符位置上的 EOF 接受状态应替换 EOF 前匹配。规则声明顺序仅在同一 reach 内决胜。覆盖反向规则顺序、fragment、非贪婪、重复 EOF、类型重映射、隐藏通道、Unicode 和胜出动作。
- 缺失末项恢复：Java LL(1) 循环守卫测试循环体 FIRST 集，恢复到 EOF 后退出循环，再由后缀匹配插入缺失项。避免以通用预测失败提前丢弃后缀。
- 失败谓词：生成 `parse_<rule>` 通过 `parse_generated` 在隐式 `entry EOF` 调用上下文中使用 committed 决策，不回溯改选已失败分支。旧签名、严格文档检查和成功后发布 Parser 回调的保证保留；新增 `recognize` 暴露规则前缀、恢复、属性绑定、预测配置和即时诊断。
- 拆分语法：独立 Parser 没有 implicit Lexer，不能据此推断 Lexer 无宿主动作或谓词。生成入口保留并转发外部 Lexer 回调；独立语法的真假谓词、胜出动作及重复调用由 Java 对照和发布包用例验证。

`conformance/recognition-cases.json` 是独立语料，`tools/recognition_oracle.py` 用固定 Java 重建预期。每个输入分别执行 Token 类型及位置、生成严格入口、生成恢复入口检查；完整检查树、诊断、剩余 Token、动作及 Listener 次序。`tests/recognition-manifest.json` 中的全部测试纳入四目标门禁。

## 判定边界

快照便利 API `Grammar.parse`／`parse_detailed`／`parse_semantic` 保留事务搜索语义，不能代替 ANTLR 分支、即时动作和恢复的验收入口。生成严格入口使用 committed 选择；需要 ANTLR 规则前缀或恢复结果时使用生成的 `recognize` 或运行时 `parse_default`。

宿主正文需要等义迁移，不翻译任意 Java/C# 程序；显式执行预算保留。有限语料不能证明任意未知输入的形式化等价。新发现的申报范围内差异必须保留失败断言、修复实现并重新验收，不能用便利 API 边界或通过数量豁免。
