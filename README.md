# k-source-tokens

K0909 · 语义标记生成 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

语义标记分类器，区分关键字（fn/let/var/struct/return）、标识符、整数字面量与行注释，拒绝空词元或非法首字符。

## 架构与安装

根门面 [`source_tokens.k`](source_tokens.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_tokens;`：

```sh
k add kense-labs/k-source-tokens --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_tokens.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖关键字/标识符/数字/注释/非法词元共 24 组语义分类校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
