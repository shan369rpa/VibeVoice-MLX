# 📋 Nhật ký Thử nghiệm

> Ghi lại tất cả các thử nghiệm theo thứ tự thời gian. Mỗi contributor thêm vào dưới dạng section mới.

---

## [2026-04-08] VieNeu-TTS — Thử nghiệm đầu tiên

**Người thực hiện:** @shan369rpa  
**Model:** VieNeu-TTS 0.3B (pnnbao97/VieNeu-TTS)  
**Kiến trúc:** Codec Language Model + NeuCodec

### Cấu hình
- Dataset: 256 segments gốc → lọc còn ~120 segments qua bộ filter regex của VieNeu
- Training: LoRA adapter, 5000 steps, bf16
- Hardware: Mac Studio M2 Ultra (192GB RAM), CPU mode

### Kết quả
| Tiêu chí | Đánh giá |
|---|---|
| Độ giống giọng | ⭐⭐ (2/5) — giọng nam nhưng không đúng tone |
| Phát âm tiếng Việt | ⭐⭐⭐ (3/5) — khá rõ |
| Nhịp điệu / ngắt nghỉ | ⭐⭐ (2/5) — quá nhanh, thiếu tĩnh lặng |
| Giọng Huế đặc trưng | ⭐ (1/5) — không nhận ra |

### Nhận xét
- Bộ filter của VieNeu quá nghiêm ngặt (regex-based) → loại bỏ phần lớn dataset có dấu tiếng Việt phức tạp
- Model học được giọng nam nhưng hoàn toàn mất tone đặc trưng của Sư Ông
- **Quyết định:** Chuyển sang GPT-SoVITS

### Audio samples
- [Chưa lưu — kết quả quá kém]

---

## [2026-04-10 → 04-14] GPT-SoVITS — Thử nghiệm thứ hai

**Người thực hiện:** @shan369rpa  
**Model:** GPT-SoVITS v2Pro (RVC-Boss/GPT-SoVITS)  
**Kiến trúc:** Autoregressive GPT + SoVITS acoustic model

### Cấu hình
- Dataset: 241 segments (≥5s, lọc bằng librosa)
- Format: `.list` file — `audio_path|speaker|lang|text`
- Language tag: `vi` → đổi thành `en` (hack vì GPT-SoVITS không hỗ trợ `vi` native)
- Hardware: Mac Studio M2 Ultra, CPU mode (v2Pro)

### Vấn đề gặp phải
1. `ModuleNotFoundError: No module named 'ffmpeg'` → cài `ffmpeg-python`
2. `fastapi==0.135.3` + `starlette==1.0.0` crash Gradio WebUI → downgrade về `fastapi==0.115.4`
3. `pytorch_model.bin` thiếu trong `chinese-roberta-wwm-ext-large` → tải bổ sung từ HF
4. Language `vi` không được hỗ trợ → hack thành `en`
5. One-Click Formatting vẫn fail sau các fix trên

### Trạng thái
⚠️ **Chưa hoàn thành** — Pipeline bị dừng do nhiều lỗi liên tiếp. Chuyển sang F5-TTS.

### Bài học
- GPT-SoVITS không thiết kế cho tiếng Việt → cần nhiều hack
- WebUI phụ thuộc nhiều vào Python/package version cụ thể
- Cần môi trường venv riêng, không share với root

---

## [2026-04-16 → 04-17] F5-TTS Vietnamese — Thử nghiệm thứ ba

**Người thực hiện:** @shan369rpa  
**Model:** F5-TTS-Vietnamese-ViVoice (hynt/F5-TTS-Vietnamese-ViVoice)  
**Kiến trúc:** Flow Matching (F5-TTS Base fine-tuned 1000h tiếng Việt)

### Cấu hình Zero-shot
- Model: `model_last.pt` (5.39GB, train trên 1000h tiếng Việt)
- Ref audio: `vi-ThichNhatHanh_man.wav` (~15s, clip tự động về 15s)
- Ref text: `"Thở vào tôi biết tôi đang thở vào. Thở ra tôi biết tôi đang thở ra."`
- Gen text: `"Bước chân an lạc trên mặt đất này là điều quý giá nhất. Mỗi bước chân đều có thể là một phép lạ."`
- Speed: 0.9 (chậm hơn mặc định để gần với phong cách thiền)
- Hardware: Mac Studio M2 Ultra, MPS backend

### Vấn đề kỹ thuật
- `torchaudio==2.11.0` yêu cầu `torchcodec` → downgrade về `torchaudio==2.5.1`
- `vocab.txt` không tồn tại trong repo → dùng `config.json` (thực ra là vocab file)
- Download `model_last.pt` 5.39GB: HF gốc chậm (843kB/s) → dùng `hf-mirror.com` tải nhanh hơn

### Kết quả Zero-shot
- Thời gian inference: ~20 giây (1 batch trên M2 Ultra)
- Output: `samples/outputs/f5-tts/infer_cli_basic.wav`
- **Đánh giá:** ⏳ Chờ feedback chủ quan

### Bước tiếp theo
- [ ] Nghe và đánh giá chất lượng zero-shot
- [ ] Nếu tốt → thử fine-tune với 241 samples
- [ ] So sánh với ref audio gốc

---

## Template cho Thử nghiệm Tiếp theo

> Copy section này khi thêm thử nghiệm mới

```markdown
## [YYYY-MM-DD] <Tên Model> — Thử nghiệm thứ N

**Người thực hiện:** @github_username  
**Model:** <tên model> (<link repo>)  
**Kiến trúc:** <mô tả ngắn>

### Cấu hình
- Dataset: 
- Training steps / epochs:
- Hardware:

### Kết quả
| Tiêu chí | Đánh giá |
|---|---|
| Độ giống giọng | ⭐⭐⭐ (3/5) |
| Phát âm tiếng Việt | |
| Nhịp điệu / ngắt nghỉ | |
| Giọng Huế đặc trưng | |

### Nhận xét


### Audio samples
- [Link hoặc path tương đối]
```
