# k-collections-sparse

K0093 · 稀疏集合 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

O(1) 稀疏集合，以 sparse/dense 双数组维护成员双射，支持插入、末尾交换删除与常数时间成员判定。

## 架构与安装

根门面 [`collections_sparse.k`](collections_sparse.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_sparse;`：

```sh
k add kense-labs/k-collections-sparse --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_sparse.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：插入并删除不同键后遍历整个键域 0..8 与非法键 -1/64，验证删除后残留稀疏索引不会产生误判。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
