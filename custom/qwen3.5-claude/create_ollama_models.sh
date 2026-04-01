#!/bin/bash

# 基础模型名
BASE_NAME="qwen3.5-claude:9b"

# 仅包含 Q4 和 Q8 的 Modelfile
FILES=("Modelfile.q4_k_m" "Modelfile.q8_0")

for FILE in "${FILES[@]}"; do
    if [ -f "$FILE" ]; then
        # 提取标签并美化（例如 q4km, q80）
        TAG=$(echo "$FILE" | cut -d'.' -f2 | tr -d '_')
        FULL_NAME="${BASE_NAME}-${TAG}"

        echo "正在从 $FILE 创建模型: $FULL_NAME ..."
        ollama create "$FULL_NAME" -f "$FILE"

        if [ $? -eq 0 ]; then
            echo "✅ 成功: $FULL_NAME"
        else
            echo "❌ 失败: $FILE"
        fi
    else
        echo "⚠️ 跳过: 未找到 $FILE"
    fi
done

echo "------------------------------------------"
ollama list | grep "$BASE_NAME"
