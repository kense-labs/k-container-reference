# k-container-reference

K0965 · 镜像引用解析 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析镜像仓库、端口、路径、标签及小写 SHA-256 摘要。默认模式补全 docker.io、library 和 latest，带摘要时移除标签。严格模式要求显式标签并保留摘要。返回规范字符串及字段偏移，原始引用留给 CRI 调用。限制输入 512 字节、规范名称 255 字节、端口 1–65535。不执行镜像下载、内容校验、层管理或实例启停。

## 使用与验证

在消费项目运行 `k add kense-labs/k-container-reference` 和 `k lock`，然后在源码中使用 `import container_reference;`。

[实现](container_reference.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

六种主机与端口、六种标签、五类仓库路径和两种标签策略，检查成功时的规范名称、字段边界及失败时状态不变。另测 k3s 暂停镜像、IPv6、摘要、非法分隔符、NUL 和重复解析。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
