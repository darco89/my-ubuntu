# Dory2.0 is not yet supported by the regular llama.cpp release. 
# NVIDIA explicitly documents this pinned implementation:
- Repository: shan18/llama.cpp — nemotron-academia
- Branch: nemotron-academia
- Exact commit: c7a2009584dce855eb7dece379010e89f1ceb521

# Clone in current directory
git clone --branch nemotron-academia https://github.com/shan18/llama.cpp.git llamacpp-dory
cd llamacpp-dory
# Do i really need to detach
git checkout --detach c7a2009584dce855eb7dece379010e89f1ceb521

