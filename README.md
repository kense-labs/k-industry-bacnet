# k-industry-bacnet

K1845 · 楼宇点位读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

BACnet 楼宇自控点位读取，校验对象类型 (AI/AO/AV/BI/BO)、实例号边界与状态位 (FAULT/OUT_OF_SERVICE)，故障读数绝不当作零值。

## 架构与安装

根门面 [`industry_bacnet.k`](industry_bacnet.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_bacnet;`：

```sh
k add kense-labs/k-industry-bacnet --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_bacnet.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：对象类型、实例号与状态标志位共 24 组 BACnet 点位读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
