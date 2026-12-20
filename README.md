# k-binaryfmt-coff

K1164 · 通用对象文件 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

通用 COFF 对象文件解析器，核对目标架构码、节表数目与符号表偏移，杜绝越过文件末尾。

## 架构与安装

根门面 [`binaryfmt_coff.k`](binaryfmt_coff.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import binaryfmt_coff;`：

```sh
k add kense-labs/k-binaryfmt-coff --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](binaryfmt_coff.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：架构码、节数与符号表偏移边界共 36 组 COFF 对象解析。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
