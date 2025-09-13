FROM ghcr.io/ggerganov/llama.cpp:full

# Copy the Q4_K_M model file
COPY model/gemma-3-12b-it-q4_0.gguf  /models/gemma-3-12b-it-q4_0.gguf  

# Expose the server port
EXPOSE 8080

# Start the server with the copied model
ENTRYPOINT ["/app/llama-server", "-m", "/models/gemma-3-12b-it-q4_0.gguf", "--host", "0.0.0.0", "--port", "8080", "--ctx-size", "4096", "--batch-size", "512"]
