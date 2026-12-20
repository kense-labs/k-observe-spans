# k-observe-spans

K0837 · 运行跨度树 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

分布式链路跨度树构造与校验器，验证单根性、父子时间包含（parent_start <= child_start <= child_end <= parent_end）与无环深度计算。

## 架构与安装

根门面 [`observe_spans.k`](observe_spans.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import observe_spans;`：

```sh
k add kense-labs/k-observe-spans --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](observe_spans.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 跨度拓扑（有效链/多根/悬空父/环路/子跨度时间越界）共 32 组树校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
