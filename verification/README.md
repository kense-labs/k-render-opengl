# 有限域契约验证

- 实现提交 `e0de43d7ed56840811dbfe0c48ee9bd29b662667`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K OpenGL Core/ES 上下文配置校验器，验证版本门槛(Core>=3.3 / ES>=3.0)、2 的幂 MSAA 采样与深度缓冲位宽(16/24/32)。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 2 个，为假的有 10 个。
- 输入边界为Core/ES 标志、版本号、MSAA 采样数(1/3/4)与深度位宽共 24 组上下文验证。
- 契约文件 SHA-256 为 `f469874ded11783033d1228babb91ed572552e4a21435a135ef35cc80f4e0577`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !render_opengl_core::valid_msaa(req.samples) {` 改为 `    if req.samples <= 0 || req.samples > 16 {` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
