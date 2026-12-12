# 有限域契约验证

- 实现提交 `a97023f0477353daef4661a149ba590d1d3c799d`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为解析镜像仓库、端口、路径、标签及小写 SHA-256 摘要。默认模式补全 docker.io、library 和 latest，带摘要时移除标签。严格模式要求显式标签并保留摘要。返回规范字符串及字段偏移，原始引用留给 CRI 调用。限制输入 512 字节、规范名称 255 字节、端口 1–65535。不执行镜像下载、内容校验、层管理或实例启停。
- [独立判据及枚举](model.k) 生成 360 个观察值，期望为真的有 63 个，为假的有 297 个。
- 输入边界为六种主机与端口、六种标签、五类仓库路径和两种标签策略，检查成功时的规范名称、字段边界及失败时状态不变。另测 k3s 暂停镜像、IPv6、摘要、非法分隔符、NUL 和重复解析。
- 契约文件 SHA-256 为 `e30af14e5b071d5f6bae79e0095ad371a50d9491f691e4d44c5873f592513554`。

## 结果

```text
states: 719 generated, 360 distinct, 0 left on queue, depth 2
actions (times enabled): Done=359 Evaluate=359
VERDICT: PASS
states: 721 generated, 361 distinct, 0 left on queue, depth 2
actions (times enabled): Done=360 Evaluate=360
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `port <= 65535` 改为 `port < 65535` 后，第 60 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
