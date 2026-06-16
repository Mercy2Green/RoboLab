# RoboLab 本机使用

## 位置

```text
/home/yurunze/peter_ws/RoboLab
```

RoboLab 已作为 `/home/yurunze/peter_ws` 的子模块添加：

```bash
cd /home/yurunze/peter_ws
git submodule status
```

## 环境

```bash
conda activate codex_robolab
```

已安装的关键版本：

```text
robolab 0.1.0
isaaclab 2.2.0
isaacsim 5.0.0.0
torch 2.7.0+cu128
```

## 运行前

```bash
cd /home/yurunze/peter_ws/RoboLab
conda activate codex_robolab
export OMNI_KIT_ACCEPT_EULA=Y
```

## 最小验证

```bash
python examples/run_empty.py --headless --num_envs 1 --num-steps 1 --task BananaInBowlTask
```

不激活环境时：

```bash
cd /home/yurunze/peter_ws/RoboLab
OMNI_KIT_ACCEPT_EULA=Y conda run -n codex_robolab python examples/run_empty.py --headless --num_envs 1 --num-steps 1 --task BananaInBowlTask
```

验证成功后会生成：

```text
output/run_empty_env/BananaInBowlTask/env_cfg.json
output/run_empty_env/BananaInBowlTask/log_0_env0.json
output/run_empty_env/episode_results.jsonl
```

## 常用命令

运行单个任务：

```bash
python examples/run_empty.py --headless --num_envs 1 --num-steps 50 --task BananaInBowlTask
```

运行多个任务：

```bash
python examples/run_empty.py --headless --num_envs 1 --num-steps 50 --task BananaInBowlTask RubiksCubeAndBananaTask
```

按 tag 运行：

```bash
python examples/run_empty.py --headless --num_envs 1 --num-steps 50 --tag spatial
```

启动 dashboard：

```bash
robolab-dashboard
```

打开：

```text
http://localhost:8080
```

## 版本检查

```bash
cd /home/yurunze/peter_ws/RoboLab
conda run -n codex_robolab python -c "import importlib.metadata as m; print('robolab', m.version('robolab')); print('isaaclab', m.version('isaaclab')); print('isaacsim', m.version('isaacsim')); print('torch', m.version('torch')); import robolab; print('robolab import OK')"
```

## 重新安装依赖

```bash
cd /home/yurunze/peter_ws/RoboLab
conda run -n codex_robolab uv pip install \
  --python /home/yurunze/miniconda3/envs/codex_robolab/bin/python \
  -e . \
  --default-index https://mirrors.aliyun.com/pypi/simple \
  --index https://pypi.nvidia.com \
  --index https://download.pytorch.org/whl/cu128 \
  --index-strategy unsafe-best-match \
  --prerelease allow \
  --torch-backend cu128
```

## 更新子模块

```bash
cd /home/yurunze/peter_ws/RoboLab
git fetch origin
git checkout <目标提交或分支>

cd /home/yurunze/peter_ws
git status --short
git submodule status
```
