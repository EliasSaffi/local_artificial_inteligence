@echo off
echo Parando processos Ollama...
taskkill /f /im ollama.exe 2>nul
timeout /t 3 /nobreak >nul

echo Configurando GPU RTX 3060ti...
set CUDA_VISIBLE_DEVICES=0
set OLLAMA_DEBUG=1

echo Iniciando Ollama...
ollama serve

pause