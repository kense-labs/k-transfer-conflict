# 有限域契约验证

- 实现提交 `149563a46b5bcaf909aae9d4e3d96cd73a0ff946`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为文件同步冲突裁决策略：支持严格失败、保留本地、保留远端、最新修改时间胜出（平局不静默丢弃）及双保留重命名。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 14 个，为假的有 6 个。
- 输入边界为五种冲突策略、本地与远端修改时间（含平局）及内容哈希差异组合。
- 契约文件 SHA-256 为 `aed791c197fea30a2f583a640d7b46c01add514a8e72ce29c22846e9949d12ab`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `local_mtime == remote_mtime` 改为 `local_mtime != remote_mtime` 后，第 12 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
