# Transformers 兼容性修复说明

## 问题概述

本项目在升级到 Transformers 4.55.4 版本后遇到了多个兼容性问题，主要涉及：

1. **模块导入路径变化** - `transformers.modeling_gpt2` 已废弃
2. **优化器参数变化** - `AdamW` 不再支持 `correct_bias` 参数
3. **调度器 API 变化** - `WarmupLinearSchedule` 已废弃
4. **Tokenizer 方法缺失** - 自定义 `BertTokenizer` 缺少 `get_vocab` 方法

## 已修复的问题

### 1. 模块导入路径修复

**问题**: `transformers.modeling_gpt2.GPT2Config` 和 `transformers.modeling_gpt2.GPT2LMHeadModel` 不存在

**修复**: 直接使用 `transformers.GPT2Config` 和 `transformers.GPT2LMHeadModel`

**影响文件**:
- `train.py`
- `train_single.py`
- `eval.py`

### 2. 优化器参数修复

**问题**: `torch.optim.AdamW` 不再支持 `correct_bias=True` 参数

**修复**: 移除 `correct_bias=True` 参数

**影响文件**:
- `train.py`
- `train_single.py`

### 3. 调度器 API 修复

**问题**: `transformers.WarmupLinearSchedule` 已废弃

**修复**: 使用 `transformers.get_linear_schedule_with_warmup`

**参数变化**:
- `warmup_steps` → `num_warmup_steps`
- `t_total` → `num_training_steps`

**影响文件**:
- `train.py`
- `train_single.py`

### 4. Tokenizer 方法修复

**问题**: 自定义 `BertTokenizer` 缺少 `get_vocab()` 方法

**修复**: 
1. 添加 `get_vocab()` 方法
2. 调整初始化顺序，确保 `self.vocab` 在调用父类初始化前设置

**影响文件**:
- `tokenizations/tokenization_bert.py`

## 修复后的兼容性

### 支持的版本组合

| 组件 | 版本 | 状态 |
|------|------|------|
| **Transformers** | 4.55.4 | ✅ 完全兼容 |
| **PyTorch** | 2.2.2 | ✅ 完全兼容 |
| **Python** | 3.12.9 | ✅ 完全兼容 |
| **NumPy** | 1.26.3 | ✅ 完全兼容 |

### 功能验证

- ✅ 模型配置加载
- ✅ 模型创建
- ✅ Tokenizer 初始化
- ✅ 优化器创建
- ✅ 调度器创建
- ✅ 训练流程
- ✅ 评估流程

## 使用方法

### 训练模型

```bash
# 基本训练
uv run python train.py --epochs 1 --batch_size 2 --raw

# 使用 BPE tokenizer
uv run python train.py --epochs 1 --batch_size 2 --bpe_token --raw

# 使用分词模式
uv run python train.py --epochs 1 --batch_size 2 --segment --raw
```

### 评估模型

```bash
uv run python eval.py --pretrained_model model/model_epoch1 --raw
```

### 生成文本

```bash
uv run python generate.py --length 50 --nsamples 4 --prefix "你好"
```

## 注意事项

### 1. 性能优化

- 新版本 Transformers 在性能上有显著提升
- 建议使用 GPU 进行训练以获得最佳性能
- 可以启用混合精度训练 (`--fp16`)

### 2. 内存使用

- 新版本可能使用更多内存
- 如果遇到内存不足，可以减小 `batch_size` 或 `stride`

### 3. 模型兼容性

- 新版本训练的模型可能与旧版本不完全兼容
- 建议在相同版本环境下进行推理

## 故障排除

### 常见问题

1. **ImportError**: 检查是否使用了正确的导入路径
2. **AttributeError**: 确认所有必需的方法都已实现
3. **TypeError**: 检查参数是否与当前版本兼容

### 调试建议

1. 使用 `--help` 参数检查脚本参数
2. 从小规模开始测试（如 `--epochs 1 --batch_size 1`）
3. 检查日志输出中的警告和错误信息

## 更新日志

- **2025-08-29**: 修复 Transformers 4.55.4 兼容性问题
- **2025-08-29**: 更新所有训练和评估脚本
- **2025-08-29**: 修复自定义 tokenizer 兼容性
- **2025-08-29**: 验证训练流程正常工作

## 技术支持

如果遇到其他兼容性问题，请：

1. 检查错误日志
2. 确认依赖版本
3. 参考 Transformers 官方迁移指南
4. 在项目 Issues 中报告问题
