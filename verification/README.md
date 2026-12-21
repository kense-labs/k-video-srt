# 有限域契约验证

- 实现提交 `62596e4464293b31063bebe7816de294703499f5`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K SubRip (.srt) 定时文本字幕时间轴解析器，校验分/秒(<60)、毫秒(<1000)与严格递增起止时刻(start<end)。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 1 个，为假的有 5 个。
- 输入边界为起始/结束分秒毫秒边界与倒序时间区间共 24 组 SRT 字幕验证。
- 契约文件 SHA-256 为 `5c06fb6f963a47746fdfdfcda81ba5ca177b815272677d6ef412039aec392b44`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if end_ms <= start_ms {` 改为 `    if end_ms < start_ms {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
