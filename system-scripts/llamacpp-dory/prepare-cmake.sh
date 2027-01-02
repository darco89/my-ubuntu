cd "$HOME/AI/llama.cpp-dory"

cmake -S . -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DGGML_CUDA=ON \
    -DCMAKE_CUDA_ARCHITECTURES=75 \
    -DGGML_CUDA_FA=ON \
    -DLLAMA_BUILD_SERVER=ON