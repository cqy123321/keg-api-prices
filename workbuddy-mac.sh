#!/bin/bash
read -p "粘贴你的KEG密钥后回车: " KEY
DIR="$HOME/.workbuddy"; mkdir -p "$DIR"
[ -f "$DIR/models.json" ] && cp "$DIR/models.json" "$DIR/models.json.bak"
python3 - "$KEY" << 'PY'
import json,sys,os
k=sys.argv[1]
models=["gpt-6.3-astra","hy4","hy4-preview","kimi-k3","kimi-k3.1-pro","minimax-m4","qwen3.8-flash","qwen3.8-max","qwen4-max","deepseek-v4.1-flash"]
data={"models":[{"id":"x-"+m,"name":m,"baseUrl":"https://station-10544.aicoming.top/v1","apiKey":k,"model":m} for m in models]}
open(os.path.expanduser("~/.workbuddy/models.json"),"w").write(json.dumps(data,ensure_ascii=False,indent=2))
PY
echo "配置完成！完全退出WorkBuddy再重开，选x-开头模型。"
