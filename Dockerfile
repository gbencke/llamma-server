FROM ghcr.io/ggerganov/llama.cpp:full

# Copy the Q4_K_M model file
COPY model/gemma-3-12b-it-q4_0.gguf  /models/gemma-3-12b-it-q4_0.gguf  
COPY model/embeddinggemma-300m-qat-Q4_0.gguf  /models/embeddinggemma-300m-qat-Q4_0.gguf

# Expose the server port
EXPOSE 8080

# Start the server with the copied model
ENTRYPOINT ["/app/llama-server", "-v", "-m", "/models/embeddinggemma-300m-qat-Q4_0.gguf", "--embedding", "--pooling", "cls", "-c", "512", "--host", "0.0.0.0", "--port", "8080", "--ctx-size", "4096", "--batch-size", "512"]
