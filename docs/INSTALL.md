# 安装说明

## 使用 uv 管理包

本项目已配置为使用 [uv](https://github.com/astral-sh/uv) 进行包管理。

### 安装 uv

```bash
# 使用 pip 安装
pip install uv

# 或者使用官方安装脚本
curl -LsSf https://astral.sh/uv/install.sh | sh
```

### 安装项目依赖

```bash
# 同步所有依赖
uv sync

# 或者激活虚拟环境后安装
uv venv
source .venv/bin/activate  # Linux/macOS
# 或 .venv\Scripts\activate  # Windows
uv pip install -e .
```

### 平台兼容性

**重要**: 本项目已针对 macOS 12.0 x86_64 平台进行了兼容性测试和配置。

#### 兼容的版本组合
- **Python**: 3.9 - 3.12 (推荐 3.12.x)
- **PyTorch**: 2.2.x 系列 (推荐 2.2.2)
- **NumPy**: 1.26.x 系列 (必须 < 2.0.0)

详细兼容性信息请查看 [PLATFORM_COMPATIBILITY.md](PLATFORM_COMPATIBILITY.md)。

### 开发依赖

```bash
# 安装开发依赖
uv sync --dev
```

## 传统方式安装

如果不想使用 uv，也可以使用传统的 pip 安装：

```bash
# 创建虚拟环境
python -m venv venv
source venv/bin/activate  # Linux/macOS
# 或 venv\Scripts\activate  # Windows

# 安装依赖
pip install -r requirements.txt

# 手动安装 PyTorch (使用兼容版本)
pip install torch==2.2.2 torchvision==0.17.2 torchaudio==2.2.2
pip install "numpy>=1.26.0,<2.0.0"
```

## 验证安装

```bash
# 验证 PyTorch
python -c "import torch; print(f'PyTorch version: {torch.__version__}')"

# 验证所有组件
python -c "import torch, torchvision, torchaudio, numpy; print(f'All components working: PyTorch {torch.__version__}, NumPy {numpy.__version__}')"

# 验证 Transformers
python -c "import transformers; print(f'Transformers version: {transformers.__version__}')"
```

## 故障排除

### 常见问题

1. **NumPy 版本冲突**: 确保使用 NumPy < 2.0.0
2. **PyTorch 平台不兼容**: 使用 PyTorch 2.2.x 系列
3. **Python 版本过低**: 使用 Python 3.9 或更高版本

更多故障排除信息请查看 [PLATFORM_COMPATIBILITY.md](PLATFORM_COMPATIBILITY.md)。
