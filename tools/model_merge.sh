model_path=/root/projects/huawei_challenge/yanmiao/ArcherCodeR/output/ArcherCodeR/mix-test/global_step_80/actor

python -m tools.model_merge merge \
    --backend fsdp \
    --local_dir ${model_path} \
    --target_dir ${model_path}/hf_model