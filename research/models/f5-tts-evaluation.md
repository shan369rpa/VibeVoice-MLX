# Đánh giá Model: F5-TTS Vietnamese

---

## Thông tin Model

- **Tên model:** F5-TTS-Vietnamese-ViVoice
- **Repo gốc:** [hynt/F5-TTS-Vietnamese-ViVoice](https://github.com/hynt/F5-TTS-Vietnamese-ViVoice)
- **Kiến trúc:** Flow Matching (khác biệt với Diffusion/Auto-Regressive thông thường)
- **Người đánh giá:** @shan369rpa
- **Ngày thử nghiệm:** 2026-04-16 → 2026-04-17

---

## Cấu hình Thử nghiệm

### Model weight (Pretrained)
- Nguồn: `model_last.pt` (5.39GB), train trên 1000h audio Việt.

### Dataset & Inference
- Kiểu test: Zero-shot (Không train thêm)
- Ref audio: `vi-ThichNhatHanh_man.wav` (~15 giây)
- Ref text: `"Thở vào tôi biết tôi đang thở vào. Thở ra tôi biết tôi đang thở ra."`
- Gen text: `"Bước chân an lạc trên mặt đất này là điều quý giá nhất. Mỗi bước chân đều có thể là một phép lạ."`
- Settings: Speed factor 0.9 (hơi chậm để mimic thiền).

### Hardware
- Mac Studio M2 Ultra (MPS Backend).
- Thời gian tạo file: ~20 giây.

---

## Kết quả

### Điểm đánh giá (1-5 ⭐)

| Tiêu chí | Điểm | Nhận xét |
|---|---|---|
| Khả năng tái tạo timbre | ⭐⭐⭐⭐ | Nhận diện được voice profile rất tốt chỉ với 15s reference. |
| Độ mượt tiếng Việt | ⭐⭐⭐⭐ | Rất tự nhiên, tone nhịp đều, ko bị robotic. |
| Nhịp điệu / ngắt nghỉ | ⭐⭐⭐⭐ | Tùy chỉnh speed 0.9 mang lại cảm giác bình tĩnh, rất khớp phong thái thiền. |
| Giọng Huế đặc trưng | ⏳ | Đang chờ kết quả đánh giá thẩm định chi tiết. |

### Audio Samples

| File | Mô tả |
|---|---|
| `samples/outputs/f5-tts/zero-shot-test-20260417.wav` | Kết quả Zero-shot generate từ 15s reference clip. |

---

## Nhận xét Chi tiết

### Điểm mạnh
- Chạy hoàn toàn tốt trên Apple Silicon (MPS), inference tốc độ rất nhanh.
- Cho ra output tự nhiên nhất trong cả 3 model từng thử nghiệm chỉ bằng Zero-shot mode.
- Có pretrained lớn 1000h tiếng Việt (lợi thế cốt lõi).

### Điểm yếu
- Bộ repo gốc mapping cấu hình load `vocab.txt` hơi mập mờ (phải rename từ `config.json`).
- Model weight dung lượng cực lớn (~5.4GB) gây khó khăn khi download trên link network yếu.

### Khuyến nghị
- [x] Nên thử fine-tune thêm (Dùng full dataset 241 files để bake giọng Huế sâu hơn nữa)
- [ ] Nên loại bỏ
- [ ] Cần thêm data

---

## Lỗi & Cách sửa

| Lỗi | Nguyên nhân | Cách sửa |
|---|---|---|
| `ModuleNotFoundError: torchcodec` | Torchaudio 2.11 dependency bug | Downgrade `torchaudio` về `2.5.1` |
| Lỗi thiếu file `vocab.txt` | Sai format config path | Copy/Rename file `config.json` thành `vocab.txt` trong checkpoint dir |
| Downloader speed limit | HuggingFace gateway congestion | Sử dụng `HF_ENDPOINT=https://hf-mirror.com` để tăng speed x10 |
