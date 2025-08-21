# Panda Factor 依赖安装指南

## 问题描述

项目中的多个节点依赖 `panda_factor` 包，如果未安装会导致以下错误：

```
No module named 'panda_factor.analysis.factor_correlation_workflow'
```

## 解决方案

### 方案1：安装 panda_factor 包（推荐）

按照以下步骤安装 panda_factor 相关依赖：

```bash
# 1. 克隆 panda_factor 仓库
git clone https://github.com/PandaAI-Tech/panda_factor.git

# 2. 进入目录
cd panda_factor

# 3. 安装相关包
pip install -e ./panda_common ./panda_factor ./panda_data ./panda_data_hub ./panda_llm ./panda_factor_server
```

### 方案2：使用项目内置的错误处理

项目已经内置了错误处理机制，当 panda_factor 不可用时，相关节点会提供友好的错误信息，指导用户安装依赖。

## 受影响的节点

以下节点依赖 panda_factor 包：

### 因子分析节点
- `factor_correlation_calculation_node.py` - 因子相关性分析
- `factor_ic_calculation_node.py` - 因子IC计算
- `factor_analysis_node.py` - 因子分析
- `factor_analysis_chart_node.py` - 因子分析图表
- `factor_correlation_chart_node.py` - 因子相关性图表
- `factor_weight_calculation_node.py` - 因子权重计算

### 因子构建节点
- `factor_build_node.py` - 因子构建
- `factor_build_node_pro.py` - 专业因子构建
- `ml_factor_build_node.py` - 机器学习因子构建
- `mtl_factor_build_node.py` - 多任务学习因子构建
- `pca_factor_build_node.py` - PCA因子构建
- `spearman_factor_build_node.py` - Spearman因子构建

### 机器学习节点
- `ml_xgboost_node.py` - XGBoost机器学习
- `ml_lstm_node.py` - LSTM机器学习
- `ml_gru_node.py` - GRU机器学习
- `xgboost_node.py` - XGBoost
- `lightgbm_node.py` - LightGBM
- `randomforest_node.py` - 随机森林
- `svm_node.py` - 支持向量机

## 技术实现

项目使用 `src/panda_plugins/utils/panda_factor_imports.py` 模块统一处理 panda_factor 的导入：

1. **优雅降级**：当模块不可用时，提供占位符函数和类
2. **友好错误信息**：包含详细的安装指导
3. **运行时检查**：在节点执行时检查依赖可用性

## 注意事项

1. **开发环境**：建议在开发环境中安装 panda_factor 以获得完整功能
2. **生产环境**：确保生产环境中已正确安装所有依赖
3. **版本兼容性**：注意 panda_factor 与当前项目的版本兼容性

## 相关链接

- [PandaFactor GitHub 仓库](https://github.com/PandaAI-Tech/panda_factor)
- [项目 README](../README.md)
- [工作流节点文档](../src/panda_plugins/internal/README.md)
