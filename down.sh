#!/bin/bash

export HF_ENDPOINT=https://hf-mirror.com

# 检查是否提供了参数
if [ $# -eq 0 ]; then
    echo "用法: $0 <列表文件> [下载目录] [类型]"
    echo ""
    echo "参数说明:"
    echo "  列表文件: 包含数据集或模型名称的列表文件（每行一个）"
    echo "           - 下载模型时使用: model.list"
    echo "           - 下载数据集时使用: dataset.list"
    echo "  下载目录: 可选，默认为当前目录下的 'downloads' 文件夹"
    echo "  类型:     可选，'dataset' 或 'model'（默认: 'model'）"
    echo ""
    echo "示例:"
    echo "  # 下载模型（默认）"
    echo "  ./down.sh model.list ./models model"
    echo ""
    echo "  # 下载数据集"
    echo "  ./down.sh dataset.list ./datasets dataset"
    exit 1
fi

LIST_FILE="$1"
DOWNLOAD_PATH="${2:-./downloads}"
ITEM_TYPE="${3:-model}"

# 根据类型设置 repo_type
REPO_TYPE="$ITEM_TYPE"

# 根据类型设置描述
if [ "$ITEM_TYPE" = "dataset" ]; then
    ITEM_DESC="数据集"
else
    ITEM_DESC="模型"
fi

# 检查文件是否存在
if [ ! -f "$LIST_FILE" ]; then
    echo "错误: 文件 '$LIST_FILE' 不存在"
    exit 1
fi

# 创建下载目录
mkdir -p "$DOWNLOAD_PATH"

echo "========================================"
echo "开始批量下载 $ITEM_DESC"
echo "列表文件: $LIST_FILE"
echo "下载目录: $DOWNLOAD_PATH"
echo "类型: $ITEM_TYPE"
echo "========================================"
echo ""

# 逐行读取文件并下载
line_num=0
success_count=0
fail_count=0

while IFS= read -r item_name; do
    line_num=$((line_num + 1))
    
    # 跳过空行和注释行（以#开头的行）
    if [[ -z "$item_name" || "$item_name" =~ ^[[:space:]]*# ]]; then
        continue
    fi
    
    # 去除前后空格
    item_name=$(echo "$item_name" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')
    
    echo "----------------------------------------"
    echo "[$line_num] 开始下载 $ITEM_DESC: $item_name"
    
    # 调用Python脚本进行下载
    python c.py "$item_name" "$DOWNLOAD_PATH/$item_name" --type "$ITEM_TYPE"
    
    if [ $? -eq 0 ]; then
        echo "[$line_num] $ITEM_DESC $item_name 下载成功 ✓"
        success_count=$((success_count + 1))
    else
        echo "[$line_num] $ITEM_DESC $item_name 下载失败 ✗"
        fail_count=$((fail_count + 1))
    fi
    
    echo "----------------------------------------"
    echo ""
done < "$LIST_FILE"

echo "========================================"
echo "所有 $ITEM_DESC 下载任务完成"
echo "成功: $success_count"
echo "失败: $fail_count"
echo "========================================"
