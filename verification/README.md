# 有限域契约验证

- 实现提交 `dadb67f3969556f235db7da8f97f369a96056551`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为O(1) 稀疏集合，以 sparse/dense 双数组维护成员双射，支持插入、末尾交换删除与常数时间成员判定。
- [独立判据及枚举](model.k) 生成 25 个观察值，期望为真的有 13 个，为假的有 12 个。
- 输入边界为插入并删除不同键后遍历整个键域 0..8 与非法键 -1/64，验证删除后残留稀疏索引不会产生误判。
- 契约文件 SHA-256 为 `c6edcabab541f6f167120cc093ee4721f10f6065a17f0c86fefcab218b68f20f`。

## 结果

```text
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
states: 51 generated, 26 distinct, 0 left on queue, depth 2
actions (times enabled): Done=25 Evaluate=25
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `found = idx >= 0 && idx < s.len && s.dense[idx] == id;` 改为 `found = idx >= 0 && idx < s.len;` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
