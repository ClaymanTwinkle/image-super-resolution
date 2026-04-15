# Image Super Resolution Script

这是一个用于自动去除水印并增强图片清晰度的脚本。

## 功能介绍
1. **去水印**：利用 `@pilio/gemini-watermark-remover` 去除输入图片中的水印。
2. **清晰度增强**：利用 `upscayl` 命令行工具（使用 `digital-art` 模型）对去水印后的图片进行超分辨率增强。

## 前置要求
- 已安装 `pnpm`：用于运行去水印工具。
- 已安装 `upscayl`：脚本会优先寻找当前目录下的 `upscayl` 二进制文件，如果找不到则尝试使用系统路径中的 `upscayl`。

## 使用方法

### 1. 赋予执行权限
```bash
chmod +x process_image.sh
```

### 2. 执行脚本

#### 方式一：只传入输入图片路径
默认输出到当前目录下，文件名会添加 `_processed` 后缀。
```bash
./process_image.sh <输入图片路径>
# 例如: ./process_image.sh my_image.png
# 输出: my_image_processed.png
```

#### 方式二：指定输出图片路径
```bash
./process_image.sh <输入图片路径> <输出图片路径>
# 例如: ./process_image.sh my_image.png final_result.png
```

## 注意事项
- 处理过程中会生成一个临时的 `_temp` 文件，处理完成后会自动删除。
- 如果 `upscayl` 无法正常运行，请确保它具有执行权限 (`chmod +x upscayl`)。
