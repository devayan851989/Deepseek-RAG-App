param(
    [string]$PythonVersion = "3.12",
    [string]$ChatModel = "deepseek-r1:7b",
    [string]$EmbeddingModel = "nomic-embed-text"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

if (-not (Get-Command py -ErrorAction SilentlyContinue)) {
    throw "Python Launcher (py) was not found. Install Python $PythonVersion and enable the Python Launcher."
}

if (-not (Get-Command ollama -ErrorAction SilentlyContinue)) {
    throw "Ollama was not found. Install Ollama for Windows and start it before running this script."
}

try {
    Invoke-RestMethod -Uri "http://localhost:11434/api/tags" -TimeoutSec 3 | Out-Null
}
catch {
    throw "Ollama is not responding at http://localhost:11434. Start Ollama, then run this script again."
}

$venvPython = Join-Path $root ".venv\Scripts\python.exe"
if (-not (Test-Path $venvPython)) {
    & py "-$PythonVersion" -m venv (Join-Path $root ".venv")
    if ($LASTEXITCODE -ne 0) {
        throw "Could not create the virtual environment with Python $PythonVersion."
    }
}

& $venvPython -m pip install --upgrade pip
if ($LASTEXITCODE -ne 0) {
    throw "Could not upgrade pip in .venv."
}

& $venvPython -m pip install -r (Join-Path $root "requirements.txt")
if ($LASTEXITCODE -ne 0) {
    throw "Could not install project requirements."
}

ollama pull $ChatModel
if ($LASTEXITCODE -ne 0) {
    throw "Could not download the Ollama chat model '$ChatModel'."
}

ollama pull $EmbeddingModel
if ($LASTEXITCODE -ne 0) {
    throw "Could not download the Ollama embedding model '$EmbeddingModel'."
}

$env:OLLAMA_CHAT_MODEL = $ChatModel
$env:OLLAMA_EMBEDDING_MODEL = $EmbeddingModel
& $venvPython -m streamlit run (Join-Path $root "app.py")
if ($LASTEXITCODE -ne 0) {
    throw "Streamlit exited with an error."
}
