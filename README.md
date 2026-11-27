# Deploy DeepSeek Model on AWS EC2 🚀 | Build a RAG App 🤖 with LangChain & ChromaDB! 🔥

### [Watch this tutorial►](https://youtu.be/YWmnD_QcZQU)
<img src="https://github.com/Spidy20/Deepseek-RAG-App/blob/master/yt_thumb.jpg">

- This video demonstrates how to deploy the DeepSeek model on AWS EC2 and build a RAG (Retrieval-Augmented Generation) application using LangChain & ChromaDB. You'll learn to set up an EC2 instance, configure dependencies, run the DeepSeek Ollama API, and integrate it with a Streamlit-based chat app to process and analyze PDF documents with AI-powered responses. 🚀
### Implementation Architecture
<img src="https://github.com/Spidy20/Deepseek-RAG-App/blob/master/deepseek-RAG-V-1.0.png">

### Used Services
- **AWS EC2**: Responsible for managing the backend of the Document Extractor using the Boto3 SDK.
- **AWS EC2**: Deploy and run the DeepSeek model efficiently on a scalable cloud instance.
- **Streamlit**: Build an interactive chat interface to test DeepSeek’s AI responses.
- **ChromaDB**: Store and retrieve vector embeddings for RAG-based document processing.
- **Ollama**: Serve and run the DeepSeek model locally on EC2 with optimized inference.

### Implementation Setup

1. **Set Up EC2 Instance** – Launch an AWS EC2 instance and configure security settings.
2. **Connect to EC2** – Access the instance via SSH and install necessary dependencies.
3. **Install Ollama** – Set up Ollama to run and manage the DeepSeek model.
4. **Test DeepSeek Model** – Run a quick shell test to verify model functionality.
5. **Install App Dependencies** – Install Streamlit, ChromaDB, and LangChain for the RAG app.
6. **Develop the Chat App** – Integrate DeepSeek with Streamlit for real-time chat interaction.
7. **Configure Security & API Access** – Set up EC2 security groups and expose the API.
8. **Test & Deploy** – Upload a PDF, query the model, analyze responses, and finalize deployment.  

# Commands

## Run locally on Windows with your GPU

These instructions run both the Streamlit app and Ollama on your Windows PC. The default models are `deepseek-r1:7b` for chat and `nomic-embed-text` for PDF embeddings. The 7B model is a suitable starting point for an 8 GB RTX 3050. Ollama handles model inference; you do not need to install CUDA Toolkit separately.

### 1. Install prerequisites

- Install **Python 3.12 (64-bit)** from [python.org](https://www.python.org/downloads/) and enable the Python Launcher (`py`) during installation.
- Install [Ollama for Windows](https://ollama.com/download/windows), start it, and leave it running. Its local API should be available at `http://localhost:11434`.
- Install a current NVIDIA driver if you have an NVIDIA GPU. In PowerShell, check that Windows can see it:

  ```powershell
  nvidia-smi
  ```

### 2. Open the project in PowerShell

If you have not downloaded the repository yet:

```powershell
git clone https://github.com/Spidy20/Deepseek-RAG-App.git
cd Deepseek-RAG-App
```

Otherwise, open PowerShell in the existing project folder (the folder containing `app.py` and `requirements.txt`). Confirm Python 3.12 is installed:

```powershell
py -3.12 --version
ollama --version
```

### 3. Create the Python environment and install libraries

**Recommended: use the included setup script.** It creates `.venv`, installs all packages from `requirements.txt`, downloads both models, and starts the app:

```powershell
.\run_local.ps1
```

If Windows blocks running the script, allow scripts for this PowerShell window only, then retry:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\run_local.ps1
```

**Manual alternative:** run these commands from the project folder instead of running the setup script:

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
ollama pull deepseek-r1:7b
ollama pull nomic-embed-text
```

The requirements install Streamlit (web UI), LangChain integrations, ChromaDB (vector storage), PyMuPDF (PDF reading), and the Ollama client. Keep Ollama running while you use the app.

### 4. Start and use the app

If using the setup script, it starts Streamlit automatically. If you followed the manual steps, start it with:

```powershell
.\.venv\Scripts\python.exe -m streamlit run app.py
```

Open [http://localhost:8501](http://localhost:8501), upload a PDF, wait for processing to finish, and ask a question in the chat box. Keep the terminal and Ollama running while chatting. Stop Streamlit with `Ctrl+C`.

### 5. Confirm GPU use

While the model is loaded (for example, during a response), run this in another PowerShell window:

```powershell
ollama ps
```

Ollama reports the processor used for the loaded model. Its API is local at `http://localhost:11434`; do not expose that port publicly for this local setup.

### Optional model overrides

The defaults can be changed when running the script:

```powershell
.\run_local.ps1 -ChatModel "deepseek-r1:7b" -EmbeddingModel "nomic-embed-text"
```

Use smaller models if you need lower memory usage, and ensure the selected embedding model is downloaded before uploading PDFs.

# Ubuntu Commands  

```sh
# Update System Packages
apt update
apt install python3-pip
python3
exit()


# To download Ollama
curl -fsSL https://ollama.com/install.sh | sh

# To download Model visit
# https://ollama.com/library/deepseek-r1:7b

# Download model 
ollama run deepseek-r1:7b

# Check API Serving
ollama serve

# Model API
curl http://localhost:11434/api/chat -d '{
  "model": "deepseek-r1:8b",
  "messages": [{ "role": "user", "content": "Write python script for hello world" }],
  "stream": false
}'

# To install requirements
python3 -m pip install -r requirements.txt

# To run App
python3 -m streamlit run app.py
```

### Give Star⭐ to this repository, and fork it to support me. 

### [Buy me a Coffee☕](https://www.buymeacoffee.com/spidy20)
### [Donate me on PayPal(It will inspire me to do more projects)](https://www.paypal.me/spidy1820)
