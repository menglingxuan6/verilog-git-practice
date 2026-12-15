# Verilog Git 练习：4 位加/减计数器

这是一个用于练习 Git 和 GitHub 工作流的小型 Verilog 工程。

## 功能

`rtl/up_down_counter.v` 实现一个带使能的 4 位同步加/减计数器：

- `rst_n = 0`：异步低电平复位，`count` 立即清零。
- `enable = 0`：保持当前值。
- `enable = 1, up = 1`：每个时钟上升沿加 1，15 之后回绕到 0。
- `enable = 1, up = 0`：每个时钟上升沿减 1，0 之后回绕到 15。

`tb/tb_up_down_counter.sv` 是自检查测试平台，覆盖复位、保持、加计数、减计数、溢出回绕和异步复位。

## 本地验证

需要 Verilator 和 Yosys。

```bash
make lint    # Verilator 静态检查
make sim     # 编译并运行自检查测试平台
make synth   # 用 Yosys 检查可综合性
make clean   # 删除生成物
```

## Git 工作流

```text
编辑文件并验证 -> git diff 检查改动 -> git add -> git commit -> git push
```

`build/`、仿真波形和系统文件已写入 `.gitignore`，不会被提交到仓库。
