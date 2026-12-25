@echo off
set /p KEY=粘贴你的KEG密钥后回车: 
set DIR=%USERPROFILE%\.workbuddy
if not exist "%DIR%" mkdir "%DIR%"
if exist "%DIR%\models.json" copy /y "%DIR%\models.json" "%DIR%\models.json.bak" >nul
powershell -NoProfile -Command "$k='%KEY%';$m=@('gpt-6.3-astra','hy4','hy4-preview','kimi-k3','kimi-k3.1-pro','minimax-m4','qwen3.8-flash','qwen3.8-max','qwen4-max','deepseek-v4.1-flash')|%%{[pscustomobject]@{id='x-'+$_;name=$_;baseUrl='https://station-10544.aicoming.top/v1';apiKey=$k;model=$_}};@{models=$m}|ConvertTo-Json -Depth 5|Out-File -Encoding utf8 '%DIR%\models.json'"
echo 配置完成！完全退出WorkBuddy再重开，选x-开头模型。
pause
