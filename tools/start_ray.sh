#!/bin/bash

HOSTFILE="/etc/hosts"

# 解析 Head 节点 IP（取第一个IP）
HEAD_IP=$(head -n 1 "$HOSTFILE" | awk '{print $1}')

# 打印解析结果
echo "Head node: $HEAD_IP"

# 启动 Head 节点
echo "start Head node ($HEAD_IP)..."
#export CUDA_VISIBLE_DEVICES=4,5,6,7
export TORCH_NCCL_ENABLE_MONITORING=0
export NCCL_SHM_DISABLE=1
export NCCL_P2P_DISABLE=1
export NCCL_IB_DISABLE=0
export NCCL_IB_GID_INDEX=3
export NCCL_IB_QPS_PER_CONNECTION=4
export NCCL_MIN_NCHANNELS=16
export NCCL_IB_HCA=mlx5
export NCCL_DEBUG=WARN
export HYDRA_FULL_ERROR=1

# 停止可能已经运行的 Ray 进程
ray stop

# 启动 Head 节点
ray start --head --port=6381 --dashboard-port=8267
HEAD_ADDRESS="$HEAD_IP:6381"

# 输出头节点的信息
echo "Ray Head started!"
echo "Dashboard Address: http://$HEAD_IP:8267"