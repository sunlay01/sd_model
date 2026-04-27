#!/bin/bash

# 1. 确保激活了 sd_env 环境
# 如果当前不是 sd_env，则尝试激活
if [[ "$CONDA_DEFAULT_ENV" != "sd_env" ]]; then
    eval "$(conda shell.zsh hook)"
    conda activate sd_env
fi

# 2. 告诉 WebUI 跳过自带的 venv 创建（我们已经有 Conda 了）
export skip_venv=1

# 3. M3 Pro 专属优化参数
# --upcast-sampling: Mac 防黑图
# --precision full --no-half: 保证 M 芯片计算不溢出
# --skip-torch-cuda-test: 我们用 Apple Silicon，不找 NVIDIA
export COMMANDLINE_ARGS="--skip-torch-cuda-test --upcast-sampling --use-cpu all --precision full --no-half"

# 4. 点火启动
./webui.sh
