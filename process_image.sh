#!/bin/bash

# 获取脚本所在目录，确保能找到同目录下的 upscayl
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
UPSCAYL_CMD="$SCRIPT_DIR/upscayl"

# 检查本地是否有 upscayl，否则尝试系统路径
if [ ! -f "$UPSCAYL_CMD" ]; then
  UPSCAYL_CMD="upscayl"
fi

process_file() {
  local INPUT_PATH="$1"
  
  # 去除拖入路径可能带有的引号（macOS 拖入文件到终端会自动加引号/转义字符）
  # 先处理两端的单引号或双引号
  INPUT_PATH="${INPUT_PATH%\'}"
  INPUT_PATH="${INPUT_PATH#\'}"
  INPUT_PATH="${INPUT_PATH%\"}"
  INPUT_PATH="${INPUT_PATH#\"}"
  # 处理末尾可能存在的空格
  INPUT_PATH=$(echo "$INPUT_PATH" | sed 's/[[:space:]]*$//')

  if [ -z "$INPUT_PATH" ]; then
    return
  fi

  if [ ! -f "$INPUT_PATH" ]; then
    echo "❌ 错误: 找不到文件: $INPUT_PATH"
    return
  fi

  # 获取文件名、后缀和目录
  filename=$(basename -- "$INPUT_PATH")
  extension="${filename##*.}"
  filename_no_ext="${filename%.*}"
  input_dir=$(dirname "$INPUT_PATH")
  
  # 定义输出路径（默认在原图目录下）
  OUTPUT_PATH="${input_dir}/${filename_no_ext}_processed.${extension}"
  TEMP_PATH="${input_dir}/${filename_no_ext}_temp.${extension}"

  echo "--------------------------------------------------"
  echo "🚀 开始处理: $filename"
  
  # Step 1: 去水印
  echo "🎨 正在去除水印..."
  pnpm dlx @pilio/gemini-watermark-remover remove "$INPUT_PATH" --output "$TEMP_PATH"

  if [ $? -ne 0 ]; then
    echo "❌ 失败: 去水印过程出错。"
    return
  fi

  # Step 2: 增强图片
  echo "🔍 正在增强清晰度 (digital-art-4x)..."
  "$UPSCAYL_CMD" run -i "$TEMP_PATH" -o "$OUTPUT_PATH" -n digital-art-4x

  if [ $? -ne 0 ]; then
    echo "❌ 失败: 图片增强过程出错。"
    rm -f "$TEMP_PATH"
    return
  fi

  # 清理
  rm -f "$TEMP_PATH"
  echo "✅ 处理完成！"
  echo "📂 输出文件: $OUTPUT_PATH"
}

# 逻辑判断：如果有参数，直接处理；如果没有参数，进入交互模式
if [ $# -gt 0 ]; then
  # 处理所有传入的参数（支持批量拖入）
  for file in "$@"; do
    process_file "$file"
  done
else
  # 交互模式：方便用户打开终端后直接拖入
  echo "💡 提示：请直接将图片拖入此窗口，然后按回车 (Enter) 开始处理。"
  echo "（可以一次拖入一张，完成后继续拖入；输入 'exit' 或按 Ctrl+C 退出）"
  
  while true; do
    read -p "📂 请拖入图片路径: " drag_input
    if [[ "$drag_input" == "exit" || "$drag_input" == "quit" ]]; then
      break
    fi
    process_file "$drag_input"
  done
fi
