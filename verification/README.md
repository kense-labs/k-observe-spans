# 有限域契约验证

- 实现提交 `e34637037c155bd6405240bf186d13b5bfd6bbd6`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为分布式链路跨度树构造与校验器，验证单根性、父子时间包含（parent_start <= child_start <= child_end <= parent_end）与无环深度计算。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 3 个，为假的有 29 个。
- 输入边界为3 跨度拓扑（有效链/多根/悬空父/环路/子跨度时间越界）共 32 组树校验。
- 契约文件 SHA-256 为 `afa7539624c518e4c6f149a7845be31f4919dbf2668c6b941a4d15d627bcc647`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            if ts_start[i] < ts_start[p] || ts_end[i] > ts_end[p] {` 改为 `            if ts_start[i] < ts_start[p] {` 后，第 5 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
