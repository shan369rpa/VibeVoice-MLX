# Triển Khai VibeVoice vLLM ASR

<a href="https://huggingface.co/microsoft/VibeVoice-ASR"><img alt="Huggingface" src="https://img.shields.io/badge/%F0%9F%A4%97%20Hugging%20Face-VibeVoice--ASR-blue"></a>

Triển khai mô hình VibeVoice ASR thành dịch vụ API hiệu suất cao sử dụng [vLLM](https://github.com/vllm-project/vllm). Plugin này cung cấp các endpoint API tương thích OpenAI để phiên âm giọng nói thành văn bản với hỗ trợ streaming.

## 🔥 Tính Năng Chính

- **🚀 Phục Vụ Hiệu Suất Cao**: Tối ưu cho suy luận ASR thông lượng cao với continuous batching của vLLM
- **📡 API Tương Thích OpenAI**: Endpoint chuẩn `/v1/chat/completions` với hỗ trợ streaming
- **🎵 Hỗ Trợ Âm Thanh Dài**: Xử lý tới 60+ phút âm thanh trong một yêu cầu
- **🔌 Kiến Trúc Plugin**: Không cần sửa mã nguồn vLLM - chỉ cần cài đặt và chạy
- **⚡ Song Song Dữ Liệu (DP)**: Chạy các bản sao mô hình độc lập trên nhiều GPU với cân bằng tải tự động qua một cổng duy nhất

## 🛠️ Cài Đặt

Sử dụng Docker Image Chính Thức vLLM (Khuyến nghị)

1. Clone kho lưu trữ
```bash
git clone https://github.com/microsoft/VibeVoice.git
cd VibeVoice
```

2. Khởi chạy server (chế độ nền)
```bash
docker run -d --gpus all --name vibevoice-vllm \
  --ipc=host \
  -p 8000:8000 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py"
```

## ⚡ Triển Khai Đa GPU

Trình khởi chạy hỗ trợ hai loại song song GPU qua cờ `--tp` và `--dp`:

| Cờ | Tên | Chức năng |
|----|-----|-----------|
| `--tp N` | Song Song Tensor | Chia **một mô hình** qua N GPU (cho mô hình quá lớn cho một GPU) |
| `--dp N` | Song Song Dữ Liệu | Chạy **N bản sao độc lập**, mỗi cái trên một GPU, với cân bằng tải tự động qua một cổng duy nhất |

### Song Song Dữ Liệu (Khuyến nghị để mở rộng thông lượng)

Chạy N bản sao độc lập trên N GPU với cân bằng tải tự động qua một cổng duy nhất.
Khi `--dp N` được chỉ định (N > 1), trình khởi chạy tự động khởi chạy N tiến trình vLLM độc lập sau reverse proxy nginx (2×N workers) để đạt thông lượng tối ưu:

```bash
docker run -d --gpus '"device=0,1,2,3"' --name vibevoice-vllm \
  --ipc=host \
  -p 8000:8000 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --dp 4"
```

Chạy trên tất cả 8 GPU:

```bash
docker run -d --gpus all --name vibevoice-vllm \
  --ipc=host \
  -p 8000:8000 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --dp 8"
```

### Song Song Tensor

Chia một mô hình qua 2 GPU (hữu ích khi bộ nhớ GPU hạn chế):

```bash
docker run -d --gpus '"device=0,1"' --name vibevoice-vllm \
  --ipc=host \
  -p 8000:8000 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --tp 2"
```

### Kết Hợp (DP × TP)

Kết hợp cả hai — ví dụ: 2 bản sao, mỗi cái chia qua 2 GPU (tổng 4 GPU):

```bash
docker run -d --gpus '"device=0,1,2,3"' --name vibevoice-vllm \
  --ipc=host \
  -p 8000:8000 \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --dp 2 --tp 2"
```

> **Lưu ý**: Tổng GPU cần thiết = `dp × tp`. Đảm bảo cung cấp đủ thiết bị GPU trong cờ `--gpus` của Docker.

3. Xem log
```bash
docker logs -f vibevoice-vllm
```

> **Lưu ý**:
> - Cờ `-d` chạy container ở chế độ nền (detached mode)
> - Dùng `docker stop vibevoice-vllm` để dừng dịch vụ
> - Mô hình sẽ được tải về cache HuggingFace (`~/.cache/huggingface`) bên trong container

## 🚀 Cách Sử Dụng

### Kiểm Tra API

Khi server vLLM đã chạy, kiểm tra bằng script đi kèm:

```bash
# Phiên âm cơ bản
docker exec -it vibevoice-vllm python3 vllm_plugin/tests/test_api.py /app/audio.wav

# Với từ khóa để nhận dạng tốt hơn các thuật ngữ cụ thể
docker exec -it vibevoice-vllm python3 vllm_plugin/tests/test_api.py /app/audio.wav --hotwords "Microsoft,VibeVoice"
```

```bash
# Với tự phục hồi từ vòng lặp lặp (cho âm thanh dài)
docker exec -it vibevoice-vllm python3 vllm_plugin/tests/test_api_auto_recover.py /app/audio.wav

# Tự phục hồi với từ khóa
docker exec -it vibevoice-vllm python3 vllm_plugin/tests/test_api_auto_recover.py /app/audio.wav --hotwords "Microsoft,VibeVoice"
```

> **Lưu ý**:
> - File audio/video phải nằm trong thư mục được mount (`/app` trong container). Sao chép file vào thư mục VibeVoice trước khi kiểm thử.
> - Từ khóa giúp cải thiện nhận dạng các thuật ngữ chuyên ngành như tên riêng, thuật ngữ kỹ thuật và tên người nói.

### Biến Môi Trường

| Biến | Mô tả | Mặc định |
|------|-------|----------|
| `VIBEVOICE_FFMPEG_MAX_CONCURRENCY` | Số tiến trình FFmpeg tối đa cho giải mã âm thanh | `64` |
| `PYTORCH_ALLOC_CONF` | Cấu hình bộ cấp phát bộ nhớ PyTorch | `expandable_segments:True` |


## 📊 Mẹo Hiệu Suất

1. **Bộ Nhớ GPU**: Dùng `--gpu-memory-utilization 0.9` để đạt thông lượng tối đa nếu có GPU chuyên dụng
2. **Kích Thước Batch**: Tăng `--max-num-seqs` để tăng khả năng đồng thời (cần nhiều bộ nhớ GPU hơn)
3. **Đồng Thời FFmpeg**: Điều chỉnh `VIBEVOICE_FFMPEG_MAX_CONCURRENCY` dựa trên số lõi CPU

## 🚨 Xử Lý Sự Cố

### Các Vấn Đề Thường Gặp

1. **"CUDA out of memory"** (Hết bộ nhớ CUDA)
   - Giảm `--gpu-memory-utilization`
   - Giảm `--max-num-seqs`
   - Dùng `--max-model-len` nhỏ hơn

2. **"Audio decoding failed"** (Giải mã âm thanh thất bại)
   - Đảm bảo FFmpeg đã cài: `ffmpeg -version`
   - Kiểm tra định dạng file audio được hỗ trợ

3. **"Model not found"** (Không tìm thấy mô hình)
   - Đảm bảo đường dẫn mô hình chứa `config.json` và trọng số mô hình
   - Tạo file tokenizer nếu thiếu

4. **"Plugin not loaded"** (Plugin không được tải)
   - Xác minh cài đặt: `pip show vibevoice`
   - Kiểm tra entry point: `pip show -f vibevoice | grep entry`
