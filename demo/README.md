# RoboLab 三任务 demo

这个目录给出一个最小入口，用 3 条 RoboLab 任务语言指令生成对应 demo 视频。

## 选用的 3 个任务

| Task | 默认语言指令 | 场景 |
|---|---|---|
| `BananaInBowlTask` | `Pick up the banana and place it in the bowl` | `banana_bowl.usda` |
| `RubiksCubeAndBananaTask` | `Put the cube and the banana in the bowl` | `rubiks_cube_banana_bowl.usda` |
| `AppleAndYogurtInBowlTask` | `Put the apple and yogurt in the bowl` | `workdesk_snacks.usda` |

## 先看场景和视频

不需要策略服务器，只让机器人保持手臂不动并开合夹爪，用来确认 3 个 task 能启动、画面能录出来：

```bash
bash demo/run_three_robolab_demos.sh --mode preview --headless
```

输出位置：

```text
output/run_gripper_toggle/<task_env>/
```

每个任务目录下会有 sensor/viewport 的 `.mp4` 文件。

## 生成真正的策略 demo

这一步需要先在另一个终端启动 OpenPI/Pi0.5 策略服务器，端口默认 `localhost:8000`。服务器启动后运行：

```bash
bash demo/run_three_robolab_demos.sh --mode policy --headless
```

输出位置：

```text
output/demo_three_tasks_pi05/
```

可以再启动 RoboLab dashboard 查看视频和日志：

```bash
cd RoboLab
uv run robolab-dashboard
```

然后浏览器打开 `http://localhost:8080`。

## 常用参数

```bash
# 显示 Isaac Sim 窗口
bash demo/run_three_robolab_demos.sh --mode preview

# 只保存 viewport 视频
bash demo/run_three_robolab_demos.sh --mode preview --video-mode viewport --headless

# 指定远程策略服务器
bash demo/run_three_robolab_demos.sh --mode policy --remote-host 192.168.1.10 --remote-port 8000 --headless
```
