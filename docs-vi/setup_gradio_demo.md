# Hướng Dẫn Cài Đặt Demo Gradio VibeVoice

Hướng dẫn từ đầu đến cuối để triển khai server ASR VibeVoice và khởi chạy demo web Gradio.

## Yêu Cầu Tiên Quyết

- GPU hỗ trợ CUDA
- Docker có hỗ trợ GPU (`nvidia-docker`)
- Kho lưu trữ VibeVoice đã được clone về máy

```bash
git clone https://github.com/microsoft/VibeVoice.git
cd VibeVoice
```

---

## Bước 1 — Khởi Chạy Server ASR

Khởi chạy container Docker chạy server vLLM ASR. Script khởi chạy xử lý mọi thứ tự động (phụ thuộc hệ thống, pip install, tải mô hình, tạo tokenizer, khởi chạy server).

### Một GPU (mặc định)

```bash
docker run -d --gpus '"device=0"' --name vibevoice-asr-demo \
  --ipc=host \
  -p 6001:6001 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --port 6001"
```

### Đa GPU với Song Song Dữ Liệu (cân bằng tải)

Chạy 4 bản sao độc lập, mỗi cái trên một GPU. vLLM tự động phân phối yêu cầu:

```bash
docker run -d --gpus '"device=0,1,2,3"' --name vibevoice-asr-demo \
  --ipc=host \
  -p 6001:6001 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app \
  -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --port 6001 --dp 4"
```

> **Mẹo**: Dùng `--dp N` cho song song dữ liệu N chiều (mở rộng thông lượng). Dùng `--tp N` cho song song tensor (mô hình lớn). Xem `vibevoice-vllm-asr.md` để biết chi tiết.

### Kiểm Tra Log

```bash
docker logs -f vibevoice-asr-demo
```

Đợi cho đến khi thấy `Application startup complete.` — nghĩa là server đã sẵn sàng.

---

## Bước 2 — Xác Nhận Server

```bash
# Kiểm tra mô hình đã được tải
curl http://localhost:6001/v1/models
```

Kết quả mong đợi:
```json
{
  "data": [{ "id": "vibevoice", ... }]
}
```

### Kiểm Tra Nhanh với File Âm Thanh

```bash
docker exec -it vibevoice-asr-demo \
  python3 /app/vllm_plugin/tests/test_api.py /app/en-Alice_woman.wav \
  --url http://localhost:6001
```

---

## Bước 3 — Khởi Chạy Demo Gradio

### Cài tmux bên trong container (để giữ nó chạy)

```bash
docker exec vibevoice-asr-demo apt-get install -y tmux
```

### Khởi chạy Gradio trong tmux

```bash
docker exec vibevoice-asr-demo bash -c \
  "PYTHONUNBUFFERED=1 tmux new-session -d -s gradio \
  'PYTHONUNBUFFERED=1 python3 /app/vllm_plugin/scripts/gradio_asr_demo_api_video.py \
  --api_url http://localhost:6001 --share \
  2>&1 | tee /tmp/gradio.log'"
```

### Lấy Link Chia Sẻ

Đợi ~20 giây, sau đó:

```bash
docker exec vibevoice-asr-demo cat /tmp/gradio.log
```

Bạn sẽ thấy:
```
✅ Connected to API: http://localhost:6001 | Model: vibevoice
🚀 Starting VibeVoice ASR Demo
* Running on local URL:  http://0.0.0.0:7860
* Running on public URL: https://xxxxxx.gradio.live
```

Link `gradio.live` có thể truy cập công khai (hiệu lực 1 tuần).

### Tùy Chọn Gradio

| Cờ | Mô tả | Mặc định |
|----|-------|----------|
| `--api_url URL` | URL server vLLM | `http://localhost:8000` |
| `--share` | Tạo link Gradio công khai | tắt |
| `--port PORT` | Cổng Gradio local | `7860` |
| `--cloudflared` | Dùng tunnel Cloudflare thay cho Gradio share | tắt |
| `--max_video_size MB` | Kích thước video upload tối đa | `50` |

---

## Quản Lý Dịch Vụ

### Dừng Gradio (giữ server ASR chạy)

```bash
docker exec vibevoice-asr-demo tmux kill-session -t gradio
```

### Khởi chạy lại Gradio

Chạy lại lệnh tmux từ Bước 3.

### Dừng Tất Cả

```bash
docker stop vibevoice-asr-demo
docker rm vibevoice-asr-demo
```

---

## Ví dụ: Cài Đặt Đầy Đủ trên GPU 0 với Cổng 6001

```bash
# 1. Khởi chạy server
docker run -d --gpus '"device=0"' --name vibevoice-asr-demo \
  --ipc=host -p 6001:6001 \
  -e VIBEVOICE_FFMPEG_MAX_CONCURRENCY=64 \
  -e PYTORCH_ALLOC_CONF=expandable_segments:True \
  -v $(pwd):/app -w /app \
  --entrypoint bash \
  vllm/vllm-openai:v0.14.1 \
  -c "python3 /app/vllm_plugin/scripts/start_server.py --port 6001"

# 2. Đợi khởi chạy (~2 phút), rồi xác nhận
docker logs -f vibevoice-asr-demo  # đợi "Application startup complete."
curl http://localhost:6001/v1/models

# 3. Cài tmux và khởi chạy Gradio
docker exec vibevoice-asr-demo apt-get install -y tmux
docker exec vibevoice-asr-demo bash -c \
  "PYTHONUNBUFFERED=1 tmux new-session -d -s gradio \
  'PYTHONUNBUFFERED=1 python3 /app/vllm_plugin/scripts/gradio_asr_demo_api_video.py \
  --api_url http://localhost:6001 --share \
  2>&1 | tee /tmp/gradio.log'"

# 4. Lấy link công khai
sleep 20 && docker exec vibevoice-asr-demo cat /tmp/gradio.log
```

## Xử Lý Sự Cố

| Vấn đề | Cách khắc phục |
|--------|---------------|
| `CUDA out of memory` | Dùng GPU khác (`device=X`) hoặc giảm `--gpu-memory-utilization 0.7` trong `start_server.py` |
| Log Gradio trống | Đợi lâu hơn (~30s); Gradio buffer output. Dùng `PYTHONUNBUFFERED=1` như trên |
| `Port already in use` | Chọn cổng khác hoặc dừng container hiện tại: `docker stop <tên> && docker rm <tên>` |
| Link share hiện "No interface" | Gradio vẫn đang tải. Đợi `Application startup complete` trong log |
| `tmux: command not found` | Chạy `docker exec <container> apt-get install -y tmux` trước |
