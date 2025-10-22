@echo off
echo Forcando modelo 100% na GPU RTX 3060ti...

REM Para todos os processos
taskkill /f /im ollama.exe 2>nul
timeout /t 2 /nobreak >nul

REM Configuracoes extremas para GPU
set CUDA_VISIBLE_DEVICES=0
set OLLAMA_DEBUG=1
set OLLAMA_NUM_PARALLEL=1
set OLLAMA_MAX_LOADED_MODELS=1

REM Carrega modelo com todas as camadas na GPU
echo Carregando llama2:13b 100% na GPU...
ollama run llama2:13b --verbose --gpu-layers -1 --threads 1

pause