# 📊 Bảng Kết quả So sánh

> Tổng hợp và so sánh khách quan giữa các model đã thử nghiệm.  
> Cập nhật sau mỗi thử nghiệm hoàn chỉnh.

---

## Bảng So sánh Tổng hợp

| Model | Kiến trúc | Data Train | Zero-shot? | Tiếng Việt | Giống giọng | Ghi chú |
|---|---|---|---|---|---|---|
| VieNeu-TTS 0.3B | LM + NeuCodec | ~120 seg (sau filter) | ❌ | ⭐⭐⭐ | ⭐⭐ | Sai tone, không có accent Huế |
| GPT-SoVITS v2Pro | AR + SoVITS | 241 seg | ⚠️ | ⭐⭐ (vi→en hack) | ❓ | Chưa hoàn thành |
| F5-TTS ViVoice | Flow Matching | 1000h pre-train | ✅ | ⭐⭐⭐⭐ | ❓ | Zero-shot đang đánh giá |

---

## Chi tiết từng Model

### VieNeu-TTS — ❌ Loại bỏ
- **Lý do:** Giọng nam nhưng không giống Sư Ông, mất hoàn toàn accent Huế và nhịp điệu thiền
- **Điểm nghẽn kỹ thuật:** Bộ filter regex loại bỏ quá nhiều data chất lượng
- **Kết luận:** Không phù hợp cho giọng nói phong cách đặc biệt

### GPT-SoVITS — ⏸️ Tạm dừng
- **Lý do tạm dừng:** Quá nhiều lỗi kỹ thuật liên quan đến macOS compatibility
- **Tiềm năng:** Có khả năng cao nếu chạy trên Linux + NVIDIA GPU
- **Đề xuất tương lai:** Thử lại trên cloud GPU (RunPod / Vast.ai)

### F5-TTS Vietnamese — 🔬 Đang đánh giá
- **Điểm mạnh:** Được train native 1000h tiếng Việt, zero-shot chỉ cần 10-15s ref audio
- **Điểm yếu chưa biết:** Chưa đánh giá chất lượng chủ quan
- **Kết quả chờ cập nhật**

---

## Tiêu chí Đánh giá (Rubric)

Mỗi thử nghiệm được đánh giá theo 4 tiêu chí:

| Tiêu chí | 1⭐ | 3⭐ | 5⭐ |
|---|---|---|---|
| **Độ giống giọng** | Hoàn toàn khác | Giống một phần, nghe ra là giọng nam | Rất giống, nhận ra ngay |
| **Phát âm tiếng Việt** | Sai nhiều dấu | Đúng phần lớn | Chuẩn, tự nhiên |
| **Nhịp điệu / ngắt nghỉ** | Quá nhanh / robotic | Có ngắt nghỉ nhưng chưa tự nhiên | Chậm rãi, tĩnh lặng như thiền |
| **Giọng Huế** | Không có | Thoáng có | Rõ ràng, đặc trưng |

---

## Audio Samples

### Reference (giọng gốc)
- `samples/reference/vi-ThichNhatHanh_man.wav` — Clip mẫu dùng làm ref audio

### VieNeu-TTS
- *(Không lưu — chất lượng quá kém)*

### GPT-SoVITS
- *(Chưa có output — pipeline chưa hoàn thành)*

### F5-TTS Vietnamese
- `samples/outputs/f5-tts/infer_cli_basic.wav` — Zero-shot test, 2026-04-17

---

## Khuyến nghị Tiếp theo

Dựa trên nghiên cứu hiện tại:

1. **Ưu tiên 1:** Đánh giá chất lượng F5-TTS zero-shot → nếu tốt, fine-tune với 241 samples
2. **Ưu tiên 2:** Thử F5-TTS fine-tuning với learning rate thấp (~1e-5) để giữ accent Huế
3. **Dự phòng:** Thử GPT-SoVITS trên cloud GPU nếu F5-TTS fine-tune không đủ giống
4. **Tương lai:** Mở rộng dataset bằng cách thu thập thêm từ YouTube/podcast Làng Mai
