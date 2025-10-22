@echo off
echo VERIFICANDO E CONFIGURANDO RTX 3060ti PARA USO EXCLUSIVO...
echo.

REM Para processos Ollama
taskkill /f /im ollama.exe 2>nul

REM Verifica drivers NVIDIA
nvidia-smi --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Drivers NVIDIA nao encontrados!
    pause
    exit /b 1
)

REM Mostra status atual da GPU
echo STATUS ATUAL DA RTX 3060ti:
nvidia-smi --query-gpu=index,name,memory.used,memory.total,utilization.gpu --format=csv

echo.
echo Verificando RTX 3060ti...
nvidia-smi --query-gpu=name --format=csv,noheader,nounits | findstr /i "3060"
if errorlevel 1 (
    echo ERRO: RTX 3060ti nao encontrada!
    pause
    exit /b 1
)

echo RTX 3060ti ENCONTRADA!
echo.
echo CONFIGURANDO PARA USO EXCLUSIVO...
set CUDA_VISIBLE_DEVICES=0
set OLLAMA_DEBUG=1

echo CONFIGURACAO CONCLUIDA!
echo Execute start_server.bat ou force_gpu.bat para iniciar.
pause