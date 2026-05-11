#!/bin/bash
# setup.sh — Script cài đặt cho Contributor mới
# Dự án: Nghiên cứu Clone Giọng Sư Ông Thích Nhất Hạnh
# Repo: https://github.com/shan369rpa/VibeVoice

set -e  # Dừng nếu có lỗi

echo "════════════════════════════════════════"
echo "  🎙️ VoiceClone Research — Setup Script"
echo "  Thích Nhất Hạnh Voice Cloning Project"
echo "════════════════════════════════════════"
echo ""

# ── Bước 1: Kiểm tra môi trường ─────────────────
echo "📋 Bước 1: Kiểm tra môi trường..."

if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 chưa được cài. Vui lòng cài Python >= 3.10"
    exit 1
fi

PYTHON_VERSION=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')")
echo "  ✅ Python $PYTHON_VERSION"

if ! command -v ffmpeg &> /dev/null; then
    echo "  ⚠️  ffmpeg chưa cài. Đang cài qua Homebrew..."
    brew install ffmpeg
fi
echo "  ✅ ffmpeg OK"

# ── Bước 2: Clone submodules nếu chưa có ────────
echo ""
echo "📦 Bước 2: Kiểm tra các model repos..."

if [ -z "$(ls -A F5-TTS-Vietnamese 2>/dev/null)" ]; then
    echo "  Đang clone submodules..."
    git submodule update --init --recursive
    echo "  ✅ Submodules đã clone"
else
    echo "  ✅ Submodules đã có sẵn"
fi

# ── Bước 3: Hỏi muốn setup model nào ───────────
echo ""
echo "🤔 Bước 3: Bạn muốn thử nghiệm model nào?"
echo "  1) F5-TTS Vietnamese (Khuyến nghị — zero-shot, nhanh)"
echo "  2) GPT-SoVITS (cần nhiều config hơn)"
echo "  3) VieNeu-TTS (kết quả hạn chế, chỉ để so sánh)"
echo "  4) Tất cả"
read -p "Nhập số (1-4): " choice

setup_f5tts() {
    echo ""
    echo "🔧 Setup F5-TTS Vietnamese..."
    cd F5-TTS-Vietnamese
    if ! command -v uv &> /dev/null; then
        pip install uv
    fi
    uv venv .venv --python 3.10
    uv pip install -e .
    uv pip install torchaudio==2.5.1

    echo ""
    echo "📥 Tải model weights (5.4GB — có thể mất 10-30 phút)..."
    mkdir -p F5-TTS-Vietnamese-ViVoice
    HF_ENDPOINT=https://hf-mirror.com python3 -c "
from huggingface_hub import hf_hub_download
import os
os.makedirs('F5-TTS-Vietnamese-ViVoice', exist_ok=True)
hf_hub_download('hynt/F5-TTS-Vietnamese-ViVoice', 'model_last.pt', local_dir='F5-TTS-Vietnamese-ViVoice')
hf_hub_download('hynt/F5-TTS-Vietnamese-ViVoice', 'config.json', local_dir='F5-TTS-Vietnamese-ViVoice')
import shutil
shutil.copy('F5-TTS-Vietnamese-ViVoice/config.json', 'F5-TTS-Vietnamese-ViVoice/vocab.txt')
print('✅ Model đã tải xong')
"
    cd ..
    echo "✅ F5-TTS Vietnamese sẵn sàng!"
    echo ""
    echo "▶️  Chạy inference:"
    echo "   cd F5-TTS-Vietnamese"
    echo "   .venv/bin/f5-tts_infer-cli \\"
    echo "     --model F5TTS_Base \\"
    echo "     --ref_audio ../samples/reference/vi-ThichNhatHanh_man.wav \\"
    echo "     --ref_text 'Thở vào tôi biết tôi đang thở vào.' \\"
    echo "     --gen_text 'Nội dung cần tổng hợp ở đây.' \\"
    echo "     --vocab_file F5-TTS-Vietnamese-ViVoice/vocab.txt \\"
    echo "     --ckpt_file F5-TTS-Vietnamese-ViVoice/model_last.pt \\"
    echo "     --output_dir ../samples/outputs/f5-tts"
}

case $choice in
    1) setup_f5tts ;;
    2) echo "📖 Xem hướng dẫn chi tiết: research/models/gpt-sovits-evaluation.md" ;;
    3) echo "📖 Xem hướng dẫn chi tiết: research/models/vieneu-tts-evaluation.md" ;;
    4) setup_f5tts ;;
    *) echo "Lựa chọn không hợp lệ" ;;
esac

echo ""
echo "════════════════════════════════════════"
echo "  ✅ Setup hoàn thành!"
echo ""
echo "  📚 Tài liệu nghiên cứu: research/README.md"
echo "  📋 Nhật ký thử nghiệm: research/EXPERIMENTS.md"
echo "  📊 So sánh kết quả:    research/RESULTS.md"
echo "════════════════════════════════════════"
