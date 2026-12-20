# k-wasm-imports

K1048 · 宿主导入表 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

宿主导入表解析器，同时校验模块哈希、符号哈希与实体种类（func/memory/table/global），拒绝种类不匹配。

## 架构与安装

根门面 [`wasm_imports.k`](wasm_imports.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_imports;`：

```sh
k add kense-labs/k-wasm-imports --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_imports.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：模块 ID、符号 ID 与种类 1..4 匹配组合共 36 组导入解析用例。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
