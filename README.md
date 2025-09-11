# Llama.cpp Server

This repository contains a Dockerized server for running Llama.cpp.

## Setup

### 1. Download the Model

You will need a Hugging Face token to download the model.

```bash
HF_TOKEN=$HFTOKEN hf download MaziyarPanahi/gemma-2b-it-GGUF --local-dir model --force-download
```

### 2. Build the Docker Image

```bash
docker build -t llama-cpp-server .
```

### 3. Run the Server

```bash
docker run --rm -p 8080:8080 llama-cpp-server
```
