@echo off
echo Criando modelo customizado para GPU...

REM Para processos
taskkill /f /im ollama.exe 2>nul
timeout /t 2 /nobreak >nul

REM Configuracoes GPU
set CUDA_VISIBLE_DEVICES=0

REM Cria modelo customizado
echo Criando modelo llama2-gpu...
ollama create llama2-gpu -f modelfile_gpu

REM Inicia servidor
echo Iniciando servidor...
start /b ollama serve
timeout /t 5 /nobreak >nul

REM Testa modelo GPU
echo Testando modelo na GPU...
ollama run llama2-gpu "teste"

echo Modelo GPU criado! Use 'llama2-gpu' no codigo.
pause