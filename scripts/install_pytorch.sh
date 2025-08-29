#!/bin/bash

# PyTorch 安装脚本 - 适用于 macOS 12.0 x86_64

echo "🔧 安装 PyTorch..."

# 检查是否在虚拟环境中
if [[ "$VIRTUAL_ENV" == "" ]]; then
    echo "❌ 请先激活虚拟环境："
    echo "source .venv/bin/activate"
    exit 1
fi

echo "📦 尝试从 PyTorch 官方源安装..."

# 尝试安装 CPU 版本
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

if [ $? -eq 0 ]; then
    echo "✅ PyTorch 安装成功！"
    echo "验证安装："
    python -c "import torch; print(f'PyTorch version: {torch.__version__}')"
else
    echo "❌ 从官方源安装失败，尝试其他方法..."
    
    # 尝试从 conda 安装
    if command -v conda &> /dev/null; then
        echo "📦 尝试使用 conda 安装..."
        conda install pytorch torchvision torchaudio cpuonly -c pytorch
    else
        echo "❌ conda 未安装，请手动安装 PyTorch："
        echo ""
        echo "方法 1: 使用 conda"
        echo "conda install pytorch torchvision torchaudio cpuonly -c pytorch"
        echo ""
        echo "方法 2: 从源码编译"
        echo "git clone https://github.com/pytorch/pytorch.git"
        echo "cd pytorch"
        echo "python setup.py install"
        echo ""
        echo "方法 3: 使用预编译的 wheel 文件"
        echo "从 https://download.pytorch.org/whl/cpu  下载对应版本的 wheel 文件"
    fi
fi
