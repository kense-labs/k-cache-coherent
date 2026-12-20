# k-cache-coherent

K0698 · 跨实例失效通知 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

跨实例缓存一致性失效处理器，基于键版本号裁决失效消息，仅当 msg_ver >= local_ver 时失效并推进版本，忽略乱序旧消息。

## 架构与安装

根门面 [`cache_coherent.k`](cache_coherent.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_coherent;`：

```sh
k add kense-labs/k-cache-coherent --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_coherent.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：本地版本 1..3、消息版本 0..4 与键存在状态共 32 组一致性失效。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
