# 稀疏集合接口草案

建议导入名为 `collections_sparse`。以下为讨论用伪签名，未承诺 K ABI。

```text
contains_id(s: SparseSet&, id: i64, found: bool&) -> i64
insert_id(s: SparseSet&, id: i64) -> i64
remove_id(s: SparseSet&, id: i64) -> i64
valid_bijection(s: SparseSet&) -> bool
clear(s: SparseSet&)
is_empty(s: SparseSet&) -> bool
size(s: SparseSet&) -> i64
at(s: SparseSet&, idx: i64) -> i64
intersect(a: SparseSet&, b: SparseSet&, out: SparseSet&)
union_into(a: SparseSet&, b: SparseSet&, out: SparseSet&)
sparse_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「为稀疏集合构造最小有效元素序列与操作，调用 contains_id。对照组覆盖空集、重复键与相同哈希」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
