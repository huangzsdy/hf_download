# Hugging Face 下载工具

一个用于批量下载 Hugging Face 数据集和模型的工具脚本。

## 功能特点

- 支持下载 Hugging Face 上的数据集和模型
- 支持批量下载（根据列表文件）
- 使用镜像加速下载（默认使用 hf-mirror.com）
- 显示下载进度和状态统计

## 项目结构

```
hf_download/
├── c.py            # Python 下载脚本
├── down.sh         # Bash 批量下载脚本
├── model.list      # 模型列表文件
├── dataset.list    # 数据集列表文件
├── README.md       # 中文说明文档
└── README_EN.md   # 英文说明文档
```

## 准备工作

### 1. 安装依赖

```bash
pip install huggingface_hub
```

### 2. 登录 Hugging Face（可选）

如果需要下载私有仓库或需要授权的数据集：

```bash
huggingface-cli login
```

## 使用方法

### 基本用法

```bash
# 下载模型（默认）
./down.sh <列表文件> [下载目录] [类型]

# 示例
./down.sh model.list ./models model
```

### 下载数据集

```bash
./down.sh dataset.list ./datasets dataset
```

### 下载模型

```bash
./down.sh model.list ./models model
```

## 参数说明

| 参数 | 说明 | 默认值 |
|------|------|--------|
| 列表文件 | 包含要下载的数据集/模型名称的文件（每行一个） | 必填 |
| 下载目录 | 本地存储路径 | ./downloads |
| 类型 | 下载类型：`dataset` 或 `model` | model |

## 列表文件格式

### model.list 示例

```
# 模型列表（#开头为注释）
Qwen/Qwen2.5-3B
bayartsogt/mongolian-gpt2
hfl/cino-large
```

### dataset.list 示例

```
# 数据集列表（#开头为注释）
imdb
glue
squad
```

## 使用示例

### 示例1：下载单个模型

```bash
python c.py Qwen/Qwen2.5-3B ./models/Qwen2.5-3B --type model
```

### 示例2：下载单个数据集

```bash
python c.py imdb ./datasets/imdb --type dataset
```

### 示例3：批量下载模型

```bash
./down.sh model.list ./models model
```

### 示例4：批量下载数据集

```bash
./down.sh dataset.list ./datasets dataset
```

## 注意事项

1. 确保有足够的磁盘空间
2. 大型模型/数据集可能需要较长时间下载
3. 部分模型/数据集需要登录后才能下载
4. 如果遇到网络问题，可以尝试使用代理

## 环境变量

- `HF_ENDPOINT`: 设置 Hugging Face 镜像地址（默认：https://hf-mirror.com）
