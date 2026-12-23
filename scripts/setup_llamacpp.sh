#!/usr/bin/env bash
# 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
# Clone and build llama.cpp (needed for GGUF conversion/quantization).
#   bash scripts/setup_llamacpp.sh              # CPU build
#   CUDA=ON bash scripts/setup_llamacpp.sh      # CUDA build
# The checkout goes to $LLAMA_CPP_DIR (default: ./llama.cpp).
set -euo pipefail

DIR="${LLAMA_CPP_DIR:-$(pwd)/llama.cpp}"

[ -d "$DIR" ] || git clone --depth 1 https://github.com/ggml-org/llama.cpp "$DIR"
cd "$DIR"
pip install -r requirements/requirements-convert_hf_to_gguf.txt
cmake -B build -DGGML_CUDA="${CUDA:-OFF}"
cmake --build build --config Release -j --target llama-quantize llama-imatrix
echo "✅ Ready: $DIR/build/bin/llama-quantize"
