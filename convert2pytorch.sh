#!/bin/bash

# 1️⃣ 设置 ABC 目录（可以改成绝对路径）
INPUT_DIR="./ABC"
OUTPUT_DIR="./ABC_pytorch"


# 2️⃣ 遍历 ABC 下所有一级子目录
for model_dir in "$INPUT_DIR"/*/; do
    # 去掉尾部斜杠，方便取目录名
    model_dir="${model_dir%/}"

    # 判断是否是 HuggingFace 模型目录
    if [[ -f "$model_dir/config.json" ]]; then
        model_name=$(basename "$model_dir")
        output_dir="$OUTPUT_DIR/${model_name}"

        echo "========================================"
        echo "🚀 开始转换模型: $model_name"
        echo "   输入: $model_dir"
        echo "   输出: $output_dir"
        echo "========================================"

        # 3️⃣ 调用 Python 转换脚本
        python convert.py \
            --input  "$model_dir" \
            --output "$output_dir"

        echo "✅ 转换完成: $model_name"
        echo
    else
        echo "⚠️ 跳过（非 HF 模型目录）: $model_dir"
    fi
done