#!/usr/bin/env bash
set -e

PORT="${PORT:-8000}"

# --------------------
# Paths
# --------------------
COMFY_DIR="/workspace/ComfyUI"
MODEL_DIR="$COMFY_DIR/models"
CKPT_DIR="$MODEL_DIR/checkpoints"
LORA_DIR="$MODEL_DIR/loras"

mkdir -p "$CKPT_DIR" "$LORA_DIR"

# --------------------
# Hugging Face auth
# --------------------
AUTH_HEADER=()
if [ -n "${HF_TOKEN:-}" ]; then
  AUTH_HEADER=(-H "Authorization: Bearer ${HF_TOKEN}")
fi

# --------------------
# Download SDXL base
# --------------------
SDXL_URL="https://huggingface.co/stabilityai/stable-diffusion-xl-base-1.0/resolve/main/sd_xl_base_1.0.safetensors?download=true"
SDXL_PATH="$CKPT_DIR/sd_xl_base_1.0.safetensors"

if [ ! -f "$SDXL_PATH" ]; then
  echo "Downloading SDXL base model..."
  curl -fL "${AUTH_HEADER[@]}" -o "$SDXL_PATH" "$SDXL_URL"
fi

# --------------------
# Download LoRA
# --------------------
LORA_URL="https://huggingface.co/datasets/sheko007/bimbo-nails/resolve/main/loras/bimbonails_sdxl_lora.safetensors?download=true"
LORA_PATH="$LORA_DIR/bimbonails_sdxl_lora.safetensors"

if [ ! -f "$LORA_PATH" ]; then
  echo "Downloading LoRA..."
  curl -fL "${AUTH_HEADER[@]}" -o "$LORA_PATH" "$LORA_URL"
fi

# --------------------
# Start ComfyUI
# --------------------
cd "$COMFY_DIR"
echo "Starting ComfyUI on port $PORT"
python main.py --listen 0.0.0.0 --port "$PORT"
