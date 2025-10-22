@echo off
echo FORCANDO RTX 3060ti EXCLUSIVAMENTE...

REM Mata TODOS os processos Ollama
echo Parando todos os processos Ollama...
taskkill /f /im ollama.exe 2>nul
wmic process where "commandline like '%%ollama%%'" delete 2>nul
timeout /t 8 /nobreak >nul

REM Verifica se RTX 3060ti esta disponivel
echo Verificando RTX 3060ti...
nvidia-smi --query-gpu=name --format=csv,noheader | findstr /i "3060" >nul
if errorlevel 1 (
    echo ERRO: RTX 3060ti nao encontrada!
    echo GPUs disponiveis:
    nvidia-smi --query-gpu=name --format=csv,noheader
    pause
    exit /b 1
)

REM Identifica o indice correto da RTX 3060ti
for /f "tokens=1,2 delims=," %%a in ('nvidia-smi --query-gpu=index,name --format=csv,noheader ^| findstr /i "3060"') do (
    set GPU_INDEX=%%a
)

REM Configuracoes CRITICAS para RTX 3060ti EXCLUSIVA
set CUDA_VISIBLE_DEVICES=%GPU_INDEX%
set OLLAMA_DEBUG=1
set OLLAMA_NUM_PARALLEL=1
set OLLAMA_MAX_LOADED_MODELS=1
set OLLAMA_GPU_LAYERS=-1
set OLLAMA_MAIN_GPU=%GPU_INDEX%
set OLLAMA_SPLIT_MODE=0
set OLLAMA_TENSOR_SPLIT=1.0
set OLLAMA_LOW_VRAM=false
set OLLAMA_FLASH_ATTENTION=true
set OLLAMA_KEEP_ALIVE=24h

echo Usando GPU %GPU_INDEX% (RTX 3060ti)

REM Inicia servidor na porta correta
echo Iniciando servidor Ollama...
start /b ollama serve
timeout /t 10 /nobreak >nul

REM Testa conexao
curl -s http://localhost:11434/api/version >nul
if errorlevel 1 (
    echo ERRO: Servidor nao iniciou corretamente
    pause
    exit /b 1
)

REM Carrega modelo na RTX 3060ti
echo CARREGANDO MODELO NA RTX 3060ti...
ollama run llama2:13b "Teste RTX 3060ti" --verbose

echo MODELO CARREGADO NA RTX 3060ti!
pause