#!/bin/bash

BASE_NAME="qwen3.5-claude"

FILES=("Modelfile.9b-q4_k_m" "Modelfile.9b-q8_0" "Modelfile.4b-q4_k_m" "Modelfile.4b-q8_0")

for FILE in "${FILES[@]}"; do
    if [ -f "$FILE" ]; then
        # Extract tag from filename (e.g., 9b-q4km, 4b-q80)
        TAG=$(echo "$FILE" | sed 's/Modelfile\.\(.*\)/\1/' | tr -d '_')
        FULL_NAME="${BASE_NAME}:${TAG}"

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
