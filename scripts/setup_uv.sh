#!/bin/bash

# GPT2-Chinese 项目 uv 设置脚本

echo "🚀 设置 GPT2-Chinese 项目..."

# 检查是否安装了 uv
if ! command -v uv &> /dev/null; then
    echo "❌ uv 未安装，正在安装..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    source ~/.bashrc 2>/dev/null || source ~/.zshrc 2>/dev/null
else
    echo "✅ uv 已安装"
fi

# 同步项目依赖
echo "📦 同步项目依赖..."
uv sync

# 提示手动安装 PyTorch
echo ""
echo "⚠️  注意：由于平台兼容性问题，PyTorch 需要手动安装"
echo "请运行以下命令："
echo ""
echo "source .venv/bin/activate"
echo "pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu"
echo ""
echo "或者安装 GPU 版本（如果有 CUDA）："
echo "pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118"
echo ""

# 激活虚拟环境
echo "🔧 激活虚拟环境..."
source .venv/bin/activate

echo "✅ 设置完成！"
echo "使用 'source .venv/bin/activate' 来激活虚拟环境"
