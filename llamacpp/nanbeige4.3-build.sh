cd "$HOME/AI/llama.cpp" || exit 1

cmake -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DGGML_NATIVE=ON \
    -DGGML_CUDA=ON \
    -DCMAKE_CUDA_ARCHITECTURES=75 \
    -DGGML_CUDA_FA=ON \
    -DLLAMA_BUILD_SERVER=ON \
    -DGGML_CUDA_FA_QUANTS="q4_0-q4_0;q5_1-q5_1;q8_0-q8_0"

# Extra params.

# -DGGML_CUDA_GRAPHS=ON \  can improve or not

# -DGGML_CUDA_FA_QUANTS=
#"q4_0-q4_0;q8_0-q8_0;f16-f16;bf16-bf16;q5_1-q5_1" \ when using kv_cache combos.


# inline prepare build 
cmake -B build -DCMAKE_BUILD_TYPE=Release -DGGML_NATIVE=ON -DGGML_CUDA=ON -DCMAKE_CUDA_ARCHITECTURES=75 -DGGML_CUDA_FA=ON -DGGML_CUDA_FA_QUANTS="q4_0-q4_0;q5_1-q5_1;q8_0-q8_0"

# Command to Build
cmake --build build --config Release -j$(nproc)