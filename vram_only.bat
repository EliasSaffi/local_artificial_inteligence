@echo off
echo Forcando modelo na VRAM da RTX 3060ti...

REM Para processos
taskkill /f /im ollama.exe 2>nul
timeout /t 3 /nobreak >nul

REM Limpa cache da RAM
echo Limpando cache da RAM...
echo 3 > /proc/sys/vm/drop_caches 2>nul

REM Configuracoes para VRAM
set CUDA_VISIBLE_DEVICES=0
set OLLAMA_GPU_LAYERS=999
set OLLAMA_MAIN_GPU=0
set OLLAMA_TENSOR_SPLIT=1.0
set OLLAMA_LOW_VRAM=false
set OLLAMA_FLASH_ATTENTION=true

REM Inicia com modelo direto na VRAM
echo Carregando na VRAM da RTX 3060ti...
ollama serve &
timeout /t 5 /nobreak >nul

REM Carrega modelo na GPU
curl -X POST http://localhost:11434/api/generate -H "Content-Type: application/json" -d "{\"model\":\"llama2:13b\",\"prompt\":\"load\",\"options\":{\"num_gpu\":1,\"gpu_layers\":999,\"main_gpu\":0,\"low_vram\":false}}"

echo Modelo carregado na VRAM!
pause