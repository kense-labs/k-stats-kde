# k-stats-kde

K1654 · 核密度估计 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

高斯核密度估计器（Gaussian KDE），校验样本非空与正带宽并保证估计密度严格非负。

## 架构与安装

根门面 [`stats_kde.k`](stats_kde.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import stats_kde;`：

```sh
k add kense-labs/k-stats-kde --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](stats_kde.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：样本数、带宽 h 与查询点位置共 24 组状态，验证中心点密度高于远端点。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
