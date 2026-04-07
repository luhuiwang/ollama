# Ollama Compose

基于 Docker Compose 的 Ollama 部署配置，支持 NVIDIA GPU 加速和自定义模型。

## 快速开始

```bash
docker compose up -d
```

启动后访问 `http://localhost:11434`。

## 前置条件

- Docker & Docker Compose
- [nvidia-container-toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)（GPU 加速）
- NVIDIA GPU（支持 CUDA）

## 目录结构

```
.
├── compose.yml          # Docker Compose 配置
├── custom/              # 自定义模型 Modelfile
│   ├── qwen3.5-claude/  # Qwen3.5 Claude Distilled (4B + 9B)
│   ├── copaw-flash/     # CoPaw Flash (4B + 9B)
│   └── carnice/         # Carnice (9B)
└── data/                # Ollama 数据持久化（git 忽略）
```

## 自定义模型

在 `custom/` 目录下放置 Modelfile，通过 `./custom:/custom:ro` 挂载到容器。

创建模型：

```bash
cd custom/qwen3.5-claude
bash create_ollama_models.sh

cd custom/copaw-flash
bash create_ollama_models.sh

cd custom/carnice
bash create_ollama_models.sh
```

## 模型列表

| 系列 | 规格 | 量化 | Ollama 名称 |
|------|------|------|-------------|
| qwen3.5-claude | 9B | Q4_K_M | qwen3.5-claude-9b-q4km |
| qwen3.5-claude | 9B | Q8_0 | qwen3.5-claude-9b-q80 |
| qwen3.5-claude | 4B | Q4_K_M | qwen3.5-claude-4b-q4km |
| qwen3.5-claude | 4B | Q8_0 | qwen3.5-claude-4b-q80 |
| copaw-flash | 9B | Q4_K_M | copaw-flash-9b-q4km |
| copaw-flash | 9B | Q8_0 | copaw-flash-9b-q80 |
| copaw-flash | 4B | Q4_K_M | copaw-flash-4b-q4km |
| copaw-flash | 4B | Q8_0 | copaw-flash-4b-q80 |
| carnice | 9B | Q4_K_M | carnice:9b-q4_k_m |
| carnice | 9B | Q8_0 | carnice:9b-q8_0 |

## OpenClaw 兼容性测试

| 模型 | 规格 | 量化 | OpenClaw 连接 | 工具调用 | 代码执行 | 长上下文 | 异常情况 |
|------|------|------|-------------|---------|---------|---------|----------|
| qwen3.5-claude | 9B | Q4_K_M | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | 无法加载 |
| qwen3.5-claude | 9B | Q8_0 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | 无法加载 |
| qwen3.5-claude | 4B | Q4_K_M | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | 无法加载 |
| qwen3.5-claude | 4B | Q8_0 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | 无法加载 |
| copaw-flash | 9B | Q4_K_M | ✅ 正常 | ✅ 正常 | ⬜ 未测试 | ⬜ 未测试 | 系统崩溃 |
| copaw-flash | 9B | Q8_0 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | - |
| copaw-flash | 4B | Q4_K_M | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | - |
| copaw-flash | 4B | Q8_0 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | - |
| carnice | 9B | Q4_K_M | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | - |
| carnice | 9B | Q8_0 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | ⬜ 未测试 | - |

**模型说明：**

| 模型系列 | 说明 |
|----------|------|
| qwen3.5-claude | Claude 4.6 Opus Reasoning Distilled |
| copaw-flash | CoPaw 专为 Agent 场景设计 |
| carnice | 基于 Qwen3.5 的 Agent 模型 |

## 硬件环境

| 组件 | 规格 |
|------|------|
| 主机 | Dell Precision 5820 Tower |
| CPU | Intel Xeon W-2123 @ 3.60GHz (4C/8T) |
| 内存 | 64GB |
| GPU 0 | NVIDIA GeForce RTX 2080 Ti Rev. A (11GB) |
| GPU 1 | NVIDIA GeForce RTX 2070 Rev. A (8GB) |
| 显存合计 | 19GB |
| 驱动 | nvidia (open source) 595.58.03 |
| 系统 | Ubuntu 24.04.4 LTS (Noble Numbat) |
| 内核 | 6.17.0-1014-nvidia |
| 磁盘 | / 250GB + /home 2TB (ext4) |

## 配置说明

| 环境变量 | 默认值 | 说明 |
|---------|--------|------|
| `CUDA_VISIBLE_DEVICES` | `0,1` | 可见 GPU 设备 |
| `OLLAMA_CONTEXT_LENGTH` | `256000` | 上下文长度 |
| `OLLAMA_HOST` | `0.0.0.0` | 监听地址 |

## 许可证

MIT
