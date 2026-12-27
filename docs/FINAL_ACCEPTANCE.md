# 0.2.4 最终验收报告与证据索引

验收版本为 `wdgodghl/moonantlr@0.2.4`。原申报书保持原样，功能范围不作缩减。
逐条实现与执行证据见 [申报范围核对](SUBMISSION_AUDIT.md)。0.2.3 增加 EOF 竞争、缺失末项恢复、生成入口谓词失败及拆分语法宿主回调回归；旧版绿色记录不能证明这些缺陷已修复。
结果以同一提交的实际执行工件为准：`final-acceptance/final.json` 记录源提交、工具链、完整清单、四目标数量、失败及未解释差异；`published-package-acceptance/result.json` 记录线上版本、下载 ZIP、安装验证、许可证和源代码一致性。任一必需报告缺失或失败均不能认定通过。

- [源码 CI 与运行记录](https://github.com/wdgodghl/MoonANTLR/actions/workflows/ci.yml)：四目标、官方 Java 再生成、汇总门禁。
- [线上发布包独立验收记录](https://github.com/wdgodghl/MoonANTLR/actions/workflows/published.yml)：发布后对同一提交运行，指定版本 `0.2.4`。
- [Mooncakes 发布模块](https://mooncakes.io/docs/wdgodghl/moonantlr)：用 `moon view wdgodghl/moonantlr@0.2.4 --json` 核对精确版本及线上 SHA-256。
- `git rev-parse HEAD` 与上述报告中的 `source.commit` 应一致；不能用其他提交的绿色记录代替。

## 九条验收指南

| 条件 | 代码及证据 | 独立复现 |
| --- | --- | --- |
| 1. MoonBit 为主要语言，moonc 不低于 1.0.0-rc3 | 运行时根目录、`csharp`、`generated`、`csv`、`evaluate` 均为 MoonBit；CI 固定 `1.0.0-rc3+59b6157b9`，`check_toolchain.py` 拒绝旧版 | `moon version --all`；`python tools/check_toolchain.py` |
| 2. 公开仓库、清晰提交 | [公开仓库](https://github.com/wdgodghl/MoonANTLR)、[提交记录](https://github.com/wdgodghl/MoonANTLR/commits/main)；报告固定 Git commit 和源指纹 | `git clone`；对照报告中的提交 |
| 3. 核心功能与清晰结构 | `docs/DELIVERY_CHECKLIST.md` 映射原申报的 JSON、Visitor、CSV、DSL、WASM 编辑器、C# 宿主迁移、预测、属性、动作及恢复 | 运行 README 示例与四目标测试 |
| 4. README 可复现 | README 包含目标、固定版本安装、生成和运行示例；`VERIFICATION.md` 含完整证据重建命令 | 从干净 checkout 执行下方命令 |
| 5. CI 检查、构建、测试 | `ci.yml` 四目标实际 check/build/test 及 Release 应用回归；完整参考重建；最终 gate；缺失/失败/旧证据/日志被改均失败 | `tools/acceptance.py target/reference/gate` |
| 6. 至少一个运行示例 | `examples/evaluate`、`csv`、`csharp`、`typed`、`editor`、`cmd/main`；独立包验收另跑九项应用/API 测试，覆盖 EOF、失败谓词及拆分语法回调 | `moon run examples/typed`；README 的编辑器命令 |
| 7. 核心路径完整测试 | 保留 0.2.2 原有全部测试；357 个官方描述、原有扩展差分、C# 58 项异常专项；完整测试清单与实际摘要相互核对 | 四个目标分别运行 `acceptance.py target` |
| 8. 发布 Mooncakes | 精确版本 `0.2.4`；干净外部临时工程只使用注册表依赖；四目标实际运行；下载线上 ZIP 并核验源提交 | `check_registry_release.py --version 0.2.4`；线上工件必须成功 |
| 9. OSI 许可证及第三方声明 | BSD-3-Clause、EPL-1.0、ANTLR 版权、C# 原始和派生许可证保留；生成器携带头部/相邻许可；实际线上 ZIP 校验 | `check_distribution.py --archive <实际线上ZIP>` |

## 完整兼容性清单

固定 ANTLR 4.13.2 完整树共有 **14 类、357 项静态描述**，包含原 13 类 350 项和 7 项 Performance 回归。`upstream-inventory.json` 列出完整上游路径与 Git blob；没有以目录本地数量代替上游清单，也没有排除其他语言标记 skip 的描述。

实际参考再生成失败数来自 `conformance/manifest.json`，迁移/未迁移和原始文件差异由 inventory 计算。每个目标的实际测试数量来自执行摘要，与 `moon test --outline` 和包含 skipped 的清单核对。门禁还对照 0.2.2 基线的测试文件及名称，防止删除旧测试后用新增数量掩盖。

58 项 C# 专项保留原语法与三个 Java 基类，核对六个原始 Git blob。比较完整 Token 和原始索引、动作顺序、成功/失败动作状态、模式及条件栈、nullable 属性帧、树、诊断位置、终止行为及失败后的实例隔离。参考驱动逐输入捕获异常，后续输入仍执行。详见 `CSHARP_MIGRATION.md` 和 `csharp/boundary-manifest.json`。

Performance 回归发现并修复了循环分支冗余、返回上下文路径重复展开及符号 SLL reach 未复用的问题。修复采用共享上下文 DAG、上游左递归循环分支裁剪及只缓存符号条件的转移；默认工作预算仍为 1,000,000。大型参考树按字符串片段表达，以规避编译器单行长度限制，所有字符与断言完整保留。

## 证据重建

准备固定 MoonBit、JDK 17、Python 3.10+、Node.js 24 和官方 ANTLR JAR。JAR SHA-256 必须为 `eae2dfa119a64327444672aff63e9ec35a20180dc5b8090b7a6ab85125df4d76`。

```sh
moon update
python tools/acceptance.py inventory
python tools/acceptance.py target --target wasm --output .local/acceptance/wasm.json
python tools/acceptance.py target --target wasm-gc --output .local/acceptance/wasm-gc.json
python tools/acceptance.py target --target js --output .local/acceptance/js.json
python tools/acceptance.py target --target native --output .local/acceptance/native.json
python tools/acceptance.py reference --jar /path/to/antlr-4.13.2-complete.jar --output .local/acceptance/reference.json
python tools/acceptance.py gate --reports .local/acceptance --output .local/acceptance/final.json
python tools/check_acceptance_gate.py --reports .local/acceptance
python tools/check_registry_release.py --version 0.2.4 --output .local/registry-acceptance/result.json
```

参考命令清单在 `tools/reference_commands.json`，完整再生成不使用 `--reuse`。CI 的 gate 汇总真实工件，校验源指纹、提交、命令退出码、日志哈希、完整测试清单、官方迁移数和失败数；故意移除、失败、过期、计数矛盾、改动日志或遗漏生成入口测试的六种负向检查也必须通过。

发布包流程在 checkout 以外创建临时模块，以固定版本从 Mooncakes 安装，不使用工作区源码或路径覆盖。实际运行 JSON/错误恢复、算术 Visitor、含换行和转义的 CSV、C# 条件编译及恢复、宿主异常后的诊断和隔离、nullable 属性与 Lexer 观测接口。Moon 注册表客户端下载的 ZIP 必须与实时线上元数据 SHA-256 相同；逐文件核对安装内容与 ZIP、核对验收提交，并调用既有许可证检查器。UTF-8 源文件的 CRLF/LF 差异单独列报；二进制不归一化。

## 保留的技术边界

有限语料通过不能证明任意未知语法的形式化等价。宿主语言正文仍须人工迁移；不承诺翻译任意 Java/C# 程序。执行仍受显式工作预算限制，不承诺跨硬件耗时一致。事务型快照便利入口与 committed ANTLR 入口各自的行为保留在架构文档中。

Boolean 便利预处理 API 保留非空返回类型；Java null 的完整返回属性、恢复状态和终止信息由观测/属性帧 API 保留。诊断措辞及目标语言异常类型拼写的既定归一化完整记录，位置、Token、状态、动作、属性和树不归一化。已知申报范围内的失败或未解释差异不能被这些边界说明豁免；门禁仍应失败。

本报告是证据索引，成功状态由同版本、同提交的实际工件产生。发布权限、线上版本或下载验证受阻时，`result.json` 写明 blocker 并失败，不能以本地打包通过代替线上验收。
