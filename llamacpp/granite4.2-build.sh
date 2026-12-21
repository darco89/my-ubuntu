cd "$HOME/AI/llama.cpp" || exit 1

cmake -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DGGML_NATIVE=ON \
    -DGGML_CUDA=ON \
    -DCMAKE_CUDA_ARCHITECTURES=75 \
    -DGGML_CUDA_FA=ON \
    -DLLAMA_BUILD_SERVER=ON \
    -DGGML_CUDA_FA_QUANTS="q4_0-q4_0;q5_1-q5_1;q8_0-q8_0"

# - GGML_CUDA_FORCE_MMQ: leave disabled.
# - GGML_CUDA_FORCE_CUBLAS: leave disabled.
# - GGML_CUDA_FA_ALL_QUANTS: unnecessary unless you want to experiment with multiple KV-cache formats.

# Command to Build
cmake --build build --config Release -j$(nproc)