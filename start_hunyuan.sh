model=models/tencent/Hunyuan-0.5B-Instruct
LOG_FILE=./logs/hunyuan0.5b.log

nohup \
vllm serve "$model" \
  --trust-remote-code \
  --tensor-parallel-size 1 \
  --dtype bfloat16 \
  --max-model-len 4096 \
  --swap-space 1.0 \
  --port 8000 \
  > /dev/null 2> "$LOG_FILE" &
