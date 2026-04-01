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
│   ├── qwen3.5-claude/
│   └── copaw-flash/
└── data/                # Ollama 数据持久化（git 忽略）
```

## 自定义模型

在 `custom/` 目录下放置 Modelfile，通过 `./custom:/custom:ro` 挂载到容器。

创建模型：

```bash
cd custom/qwen3.5-claude
bash create_ollama_models.sh
```

## 配置说明

| 环境变量 | 默认值 | 说明 |
|---------|--------|------|
| `CUDA_VISIBLE_DEVICES` | `0,1` | 可见 GPU 设备 |
| `OLLAMA_CONTEXT_LENGTH` | `256000` | 上下文长度 |
| `OLLAMA_HOST` | `0.0.0.0` | 监听地址 |

## 许可证

MIT
