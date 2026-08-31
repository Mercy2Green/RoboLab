# RoboLab 本机使用说明

本文记录当前机器上 RoboLab 的环境配置和最小使用方式。上游项目说明仍以 `README.md` 为准。

## 环境位置

- 项目目录：`/home/m2g/workspace/m2g_vla_benchmark/RoboLab`
- Python 环境：`/home/m2g/workspace/m2g_vla_benchmark/RoboLab/.venv`
- 环境管理工具：`uv`
- uv 路径：`/home/m2g/.local/bin/uv`
- ffmpeg：使用 `imageio-ffmpeg` 提供的二进制，已链接到 `RoboLab/.venv/bin/ffmpeg`

已安装的关键依赖：

- Python 3.11.15
- RoboLab 0.1.0
- Isaac Sim 5.0.0.0
- Isaac Lab 2.2.0
- PyTorch 2.7.0+cu128

说明：已有 conda 环境 `isaacsim5` 检测到为 Isaac Sim 5.1.0，并使用当前仓库 `IsaacLab` 的 editable 版本，不满足 RoboLab 要求，因此本机 RoboLab 使用独立 `.venv`。

## 基本用法

进入目录：

```bash
cd /home/m2g/workspace/m2g_vla_benchmark/RoboLab
```

推荐直接用 `uv run` 执行命令：

```bash
OMNI_KIT_ACCEPT_EULA=Y /home/m2g/.local/bin/uv run python examples/run_empty.py --headless --num_envs 1 --task BananaInBowlTask --num-steps 1
```

也可以先激活环境：

```bash
cd /home/m2g/workspace/m2g_vla_benchmark/RoboLab
source .venv/bin/activate
export OMNI_KIT_ACCEPT_EULA=Y
python examples/run_empty.py --headless --num_envs 1 --task BananaInBowlTask --num-steps 1
```

```bash
cd /home/m2g/workspace/m2g_vla_benchmark/RoboLab
source .venv/bin/activate
export OMNI_KIT_ACCEPT_EULA=Y
python examples/run_empty.py --num_envs 1 --task BananaInBowlTask --num-steps 1
```

## 已验证命令

导入检查：

```bash
cd /home/m2g/workspace/m2g_vla_benchmark/RoboLab
OMNI_KIT_ACCEPT_EULA=Y /home/m2g/.local/bin/uv run python -c "import robolab, isaaclab, isaacsim, torch; print(robolab.__version__, torch.__version__, torch.cuda.is_available())"
```

预期结果类似：

```text
0.1.0 2.7.0+cu128 True
```

最小仿真检查：

```bash
cd /home/m2g/workspace/m2g_vla_benchmark/RoboLab
OMNI_KIT_ACCEPT_EULA=Y /home/m2g/.local/bin/uv run python examples/run_empty.py --headless --num_envs 1 --task BananaInBowlTask --num-steps 1
```

已在本机验证该命令可以启动 Isaac Sim，加载 `BananaInBowlTask`，执行 1 step。

运行输出默认保存到：

```text
RoboLab/output/run_empty_env/
```

## 常用命令

查看示例参数：

```bash
OMNI_KIT_ACCEPT_EULA=Y /home/m2g/.local/bin/uv run python examples/run_empty.py --help
```

运行 RoboLab dashboard：

```bash
cd /home/m2g/workspace/m2g_vla_benchmark/RoboLab
/home/m2g/.local/bin/uv run robolab-dashboard
```

然后打开：

```text
http://localhost:8080
```

## 注意事项

- 首次启动 Isaac Sim 会比较慢，加载资产和 shader 缓存可能需要数分钟。
- `RoboLab/.venv` 约 19GB，`/home/m2g/.cache/uv` 约 50GB。
- `RoboLab/output/`、`.venv/`、`__pycache__/` 等是运行生成物，不需要提交。
- 如果 `uv run` 自动生成 `uv.lock`，当前本地已通过子模块 exclude 忽略它。
- 运行时看到 Isaac Sim/Omniverse 的 warning 不一定代表失败；以进程退出码和是否完成任务输出为准。
