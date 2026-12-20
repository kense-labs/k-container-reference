# k-container-reference

K0965 · 镜像引用解析 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析镜像仓库、端口、路径、标签及小写 SHA-256 摘要。默认模式补全 docker.io、library 和 latest，带摘要时移除标签。严格模式要求显式标签并保留摘要。返回规范字符串及字段偏移，原始引用留给 CRI 调用。限制输入 512 字节、规范名称 255 字节、端口 1–65535。不执行镜像下载、内容校验、层管理或实例启停。

## 架构与安装

根门面 [`container_reference.k`](container_reference.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import container_reference;`：

```sh
k add kense-labs/k-container-reference --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](container_reference.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：六种主机与端口、六种标签、五类仓库路径和两种标签策略，检查成功时的规范名称、字段边界及失败时状态不变。另测 k3s 暂停镜像、IPv6、摘要、非法分隔符、NUL 和重复解析。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
