@echo off
echo CONFIGURANDO RTX 3060ti PARA PROCESSAMENTO 100%% GPU...

REM Para todos os processos Ollama
echo Parando processos Ollama...
taskkill /f /im ollama.exe 2>nul
wmic process where "commandline like '%%ollama%%'" delete 2>nul
timeout /t 8 /nobreak >nul

REM Identifica RTX 3060ti
echo Localizando RTX 3060ti...
for /f "tokens=1,2 delims=," %%a in ('nvidia-smi --query-gpu=index,name --format=csv,noheader ^| findstr /i "3060"') do (
    set RTX_INDEX=%%a
    echo RTX 3060ti encontrada no indice %%a
)

if not defined RTX_INDEX (
    echo ERRO: RTX 3060ti nao encontrada!
    nvidia-smi --query-gpu=index,name --format=csv
    pause
    exit /b 1
)

REM Configuracoes CRITICAS para RTX 3060ti exclusiva
set CUDA_VISIBLE_DEVICES=%RTX_INDEX%
set OLLAMA_NUM_PARALLEL=1
set OLLAMA_MAX_LOADED_MODELS=1
set OLLAMA_ORIGINS=*
set OLLAMA_HOST=0.0.0.0:11434
set OLLAMA_KEEP_ALIVE=24h
set OLLAMA_GPU_LAYERS=-1
set OLLAMA_MAIN_GPU=%RTX_INDEX%
set OLLAMA_SPLIT_MODE=0
set OLLAMA_TENSOR_SPLIT=1.0
set OLLAMA_LOW_VRAM=false
set OLLAMA_FLASH_ATTENTION=true

REM Verifica modelo
echo Verificando modelo llama2:13b...
ollama list | findstr llama2:13b >nul || (
    echo Baixando llama2:13b...
    ollama pull llama2:13b
)

REM Inicia servidor
echo Iniciando servidor na RTX 3060ti...
start /b ollama serve
timeout /t 10 /nobreak >nul

REM Pre-carrega FORÇADAMENTE na RTX 3060ti
echo CARREGANDO MODELO 100%% NA RTX 3060ti...
curl -X POST http://localhost:11434/api/generate -H "Content-Type: application/json" -d "{\"model\":\"llama2:13b\",\"prompt\":\"GPU RTX 3060ti carregada\",\"stream\":false,\"keep_alive\":\"24h\",\"options\":{\"num_thread\":1,\"num_gpu\":1,\"main_gpu\":%RTX_INDEX%,\"split_mode\":0}}"

echo MODELO CARREGADO NA RTX 3060ti!
echo Servidor: http://localhost:11434
pause
