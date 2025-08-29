# 平台兼容性说明

## macOS 12.0 x86_64 兼容性

本项目已在 macOS 12.0 x86_64 平台上测试并确认兼容性。

### 兼容的版本组合

#### Python 版本
- **推荐**: Python 3.9 - 3.12
- **当前使用**: Python 3.12.9
- **限制**: 不支持 Python 3.8 及以下版本

#### PyTorch 版本
- **推荐**: PyTorch 2.2.x 系列
- **当前使用**: PyTorch 2.2.2
- **兼容性**: 完全支持 macOS 12.0 x86_64

#### NumPy 版本
- **推荐**: NumPy 1.26.x 系列
- **当前使用**: NumPy 1.26.3
- **重要**: 必须使用 NumPy < 2.0.0，因为 PyTorch 2.2.x 是用 NumPy 1.x 编译的

#### SentencePiece 版本
- **推荐**: SentencePiece 0.2.x 系列
- **当前使用**: SentencePiece 0.2.1
- **兼容性**: 完全支持 macOS 12.0 x86_64 和 Python 3.12

### 版本兼容性矩阵

| 组件 | 推荐版本 | 兼容版本范围 | 说明 |
|------|----------|--------------|------|
| Python | 3.12.x | 3.9 - 3.12 | 不支持 3.8 及以下 |
| PyTorch | 2.2.2 | 2.2.0 - 2.2.x | 完全支持 macOS 12.0 x86_64 |
| TorchVision | 0.17.2 | 0.17.0 - 0.17.x | 与 PyTorch 2.2.x 配套 |
| TorchAudio | 2.2.2 | 2.2.0 - 2.2.x | 与 PyTorch 2.2.x 配套 |
| NumPy | 1.26.3 | 1.26.0 - 1.99.x | 必须 < 2.0.0 |
| SentencePiece | 0.2.1 | 0.2.0 - 0.2.x | 支持 BPE tokenizer 功能 |

### 安装说明

#### 使用 uv 自动安装（推荐）

```bash
# 项目已配置好兼容版本，直接同步即可
uv sync
```

#### 手动安装（如果需要特定版本）

```bash
# 激活虚拟环境
source .venv/bin/activate

# 安装兼容的版本
pip install torch==2.2.2 torchvision==0.17.2 torchaudio==2.2.2
pip install "numpy>=1.26.0,<2.0.0"
pip install "sentencepiece>=0.2.0"
```

### 常见问题

#### 1. NumPy 版本冲突
**错误信息**: `A module that was compiled using NumPy 1.x cannot be run in NumPy 2.x`
**解决方案**: 降级 NumPy 到 1.x 版本

#### 2. PyTorch 平台不兼容
**错误信息**: `Distribution torch can't be installed because it doesn't have a source distribution or wheel for the current platform`
**解决方案**: 使用 PyTorch 2.2.x 系列，该系列完全支持 macOS 12.0 x86_64

#### 3. Python 版本过低
**错误信息**: `requires-python value includes Python versions that are not supported by your dependencies`
**解决方案**: 使用 Python 3.9 或更高版本

#### 4. SentencePiece 编译失败
**错误信息**: `Failed to build sentencepiece`
**解决方案**: 使用预编译的 wheel 版本（如 0.2.1），避免从源码编译

### 测试兼容性

运行以下命令验证安装：

```bash
# 验证 PyTorch
uv run python -c "import torch; print(f'PyTorch: {torch.__version__}')"

# 验证所有组件
uv run python -c "import torch, torchvision, torchaudio, numpy; print(f'All components working: PyTorch {torch.__version__}, NumPy {numpy.__version__}')"

# 验证 SentencePiece
uv run python -c "import sentencepiece; print(f'SentencePiece: {sentencepiece.__version__}')"

# 验证 BPE Tokenizer
uv run python test_bpe_tokenizer.py
```

### 更新建议

- 定期检查 PyTorch 新版本对 macOS 12.0 x86_64 的支持
- 在升级任何组件前，先测试兼容性
- 保持 NumPy 版本在 1.x 范围内，直到 PyTorch 完全支持 NumPy 2.x
- SentencePiece 建议使用预编译版本，避免编译问题
