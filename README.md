# k-transfer-conflict

K0519 · 文件冲突处理 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

文件同步冲突裁决策略：支持严格失败、保留本地、保留远端、最新修改时间胜出（平局不静默丢弃）及双保留重命名。

## 架构与安装

根门面 [`transfer_conflict.k`](transfer_conflict.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import transfer_conflict;`：

```sh
k add kense-labs/k-transfer-conflict --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](transfer_conflict.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：五种冲突策略、本地与远端修改时间（含平局）及内容哈希差异组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
