#!/usr/bin/env bash

# Panda Quantflow 服务器启动脚本

# 设置项目根目录
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 获取conda路径
CONDA_PATH=""
if [ -n "$CONDA_EXE" ]; then
  # 如果CONDA_EXE环境变量存在
  CONDA_PATH="$CONDA_EXE"
  CONDA_ROOT="$(dirname "$(dirname "$CONDA_EXE")")"
elif command -v conda >/dev/null 2>&1; then
  # 如果conda在PATH中
  CONDA_PATH="$(command -v conda)"
  CONDA_ROOT="$(dirname "$(dirname "${CONDA_PATH}")")"
elif [ -f "$HOME/miniconda3/bin/conda" ]; then
  # 常见的miniconda安装路径
  CONDA_PATH="$HOME/miniconda3/bin/conda"
  CONDA_ROOT="$HOME/miniconda3"
elif [ -f "$HOME/anaconda3/bin/conda" ]; then
  # 常见的anaconda安装路径
  CONDA_PATH="$HOME/anaconda3/bin/conda"
  CONDA_ROOT="$HOME/anaconda3"
else
  echo "[ERROR] conda not found. Please install Anaconda/Miniconda and ensure it's on PATH." >&2
  exit 1
fi

# 检查并激活panda环境
CONDA_ENV_NAME="panda"
echo "[INFO] 检查conda环境: $CONDA_ENV_NAME"

if "${CONDA_PATH}" env list | grep -q "$CONDA_ENV_NAME"; then
    echo "[INFO] 发现conda环境: $CONDA_ENV_NAME, 正在激活..."
    source "${CONDA_ROOT}/etc/profile.d/conda.sh"
    conda activate "$CONDA_ENV_NAME"
    echo "[SUCCESS] conda环境已激活: $CONDA_ENV_NAME"
else
    echo "[ERROR] conda环境 $CONDA_ENV_NAME 不存在，请先创建该环境" >&2
    echo "[INFO] 可以使用以下命令创建环境: conda create -n $CONDA_ENV_NAME python=3.12 -y" >&2
    exit 1
fi

# 显示当前环境信息
echo "[INFO] 当前Python环境: $(which python)"
echo "[INFO] Python版本: $(python --version)"

# 安装当前模块
echo "[INFO] 开始安装当前模块..."

# 检查是否有pyproject.toml文件
if [ -f "pyproject.toml" ]; then
    echo "[INFO] 发现pyproject.toml，安装项目依赖..."
    pip install -e .
    if [ $? -eq 0 ]; then
        echo "[SUCCESS] 模块安装成功"
    else
        echo "[ERROR] 模块安装失败"
        exit 1
    fi
elif [ -f "setup.py" ]; then
    echo "[INFO] 发现setup.py，使用pip install -e .安装..."
    pip install -e .
    if [ $? -eq 0 ]; then
        echo "[SUCCESS] 模块安装成功"
    else
        echo "[ERROR] 模块安装失败"
        exit 1
    fi
else
    echo "[WARNING] 未发现pyproject.toml或setup.py文件，跳过模块安装"
fi

# 设置环境变量
export PYTHONPATH="${PROJECT_ROOT}/src:${PYTHONPATH:-}"

# 设置默认配置
export RUN_MODE="LOCAL"
export SERVER_ROLE="ALL"
export LOG_LEVEL="DEBUG"
export LOG_CONSOLE="true"
export LOG_FILE="true"

# MongoDB 配置
export MONGO_URI="localhost:27017"
export DATABASE_NAME="panda"
export MONGO_USER="panda"
export MONGO_PASSWORD="panda"
export MONGO_AUTH_DB="admin"
export MONGO_TYPE="single"

# Redis 配置 (使用本地默认配置)
export REDIS_HOST="192.168.2.49"
export REDIS_PORT="7379"
export REDIS_DB="0"
export REDIS_PASSWORD="redis_test"
export REDIS_MAX_CONNECTIONS="10"

# MySQL 配置 (使用本地默认配置)
export MYSQL_HOST="192.168.2.49"
export MYSQL_PORT="23306"
export MYSQL_USER="root"
export MYSQL_PASSWORD="ming"
export MYSQL_DATABASE="panda"

echo ""
echo "=========================================="
echo "启动 Panda Quantflow 服务器"
echo "=========================================="
echo "项目根目录: ${PROJECT_ROOT}"
echo "Python 路径: ${PYTHONPATH}"
echo "conda环境: $CONDA_ENV_NAME"
echo ""

# 创建必要的目录
mkdir -p logs run

echo "启动服务器..."
echo "访问地址: http://localhost:8000"
echo "按 Ctrl+C 停止服务器"
echo ""

# 启动服务器
cd "${PROJECT_ROOT}"
python src/panda_server/main.py
