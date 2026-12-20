# 有限域契约验证

- 实现提交 `fa85dfa15a5c4c560d22e54bf4c628d996b1028e`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为跨实例缓存一致性失效处理器，基于键版本号裁决失效消息，仅当 msg_ver >= local_ver 时失效并推进版本，忽略乱序旧消息。
- [独立判据及枚举](model.k) 生成 35 个观察值，期望为真的有 24 个，为假的有 11 个。
- 输入边界为本地版本 1..3、消息版本 0..4 与键存在状态共 32 组一致性失效。
- 契约文件 SHA-256 为 `ab2b70d0a8bfc53135eeedd2d1b66a1fdfdeb1949b248f56090dbdf4f8be6010`。

## 结果

```text
states: 69 generated, 35 distinct, 0 left on queue, depth 2
actions (times enabled): Done=34 Evaluate=34
VERDICT: PASS
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if msg_ver >= c.ver[key] {` 改为 `    if msg_ver > c.ver[key] {` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
