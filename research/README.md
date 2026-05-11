# 🎙️ Dự án Nghiên cứu Clone Giọng Sư Ông Thích Nhất Hạnh

> **Mục tiêu:** Ứng dụng công nghệ Text-to-Speech (TTS) và Fine-tuning để tạo ra một mô hình giọng nói có thể tái hiện trung thực giọng đọc của Thiền sư **Thích Nhất Hạnh** (Làng Mai) — giọng trầm ấm, chậm rãi, mang dấu ấn giọng Huế đặc trưng.

---

## 📌 Tổng quan Dự án

| Hạng mục | Thông tin |
|---|---|
| **Dữ liệu huấn luyện** | 256 audio segments (đã lọc còn 241 segment ≥5s) |
| **Thời lượng data** | ~60 phút âm thanh sạch |
| **Ngôn ngữ** | Tiếng Việt (giọng Trung — Huế) |
| **Repo chính** | [shan369rpa/VibeVoice](https://github.com/shan369rpa/VibeVoice) |
| **Trạng thái** | 🔬 Đang nghiên cứu |

---

## 🧪 Các Model Đang Thử Nghiệm

| Model | Kiến trúc | Trạng thái | Kết quả |
|---|---|---|---|
| [VieNeu-TTS](../VieNeu-TTS/) | LM + NeuCodec (0.3B) | ❌ Kém — giọng nữ, sai tone | [Xem chi tiết](models/vieneu-tts-evaluation.md) |
| [GPT-SoVITS](../GPT-SoVITS/) | AR + SoVITS | ⚠️ Đang thử — gặp lỗi pipeline | [Xem chi tiết](models/gpt-sovits-evaluation.md) |
| [F5-TTS Vietnamese](../F5-TTS-Vietnamese/) | Flow Matching | 🔬 Zero-shot đang test | [Xem chi tiết](models/f5-tts-evaluation.md) |

---

## 📁 Cấu trúc Repository

```
VibeVoice/
├── research/                   # Tài liệu nghiên cứu (thư mục này)
│   ├── README.md               # File bạn đang đọc
│   ├── EXPERIMENTS.md          # Nhật ký thử nghiệm chi tiết
│   ├── RESULTS.md              # Kết quả tổng hợp & so sánh
│   └── models/                 # Đánh giá từng model
├── data/                       # Dataset và scripts xử lý data
│   ├── README.md               # Hướng dẫn data
│   ├── thichnhathanh.list      # Danh sách audio segments đã lọc
│   └── prepare_data.py         # Script chuẩn bị dataset
├── samples/                    # Audio samples kết quả
│   ├── reference/              # Giọng Sư Ông gốc (ref audio)
│   └── outputs/                # Audio tổng hợp từ các model
│       ├── f5-tts/
│       ├── gpt-sovits/
│       └── vieneu-tts/
├── tools/                      # Scripts hỗ trợ
│   └── setup.sh                # Script cài đặt cho contributor mới
│
# Các model TTS (Git Submodules — clone bằng --recurse-submodules)
├── F5-TTS-Vietnamese/          # github.com/nguyenthienhy/F5-TTS-Vietnamese
├── GPT-SoVITS/                 # github.com/RVC-Boss/GPT-SoVITS
├── VibeVoice-community/        # github.com/vibevoice-community/VibeVoice
└── VieNeu-TTS/                 # github.com/pnnbao97/VieNeu-TTS
```

---

## 🚀 Bắt đầu (Contributor Mới)

### 1. Clone repo kèm submodules
```bash
git clone --recurse-submodules https://github.com/shan369rpa/VibeVoice.git
cd VibeVoice
```

### 2. Cài đặt môi trường
```bash
bash tools/setup.sh
```

### 3. Thử nghiệm một model
Xem hướng dẫn chi tiết trong từng thư mục model, sau đó ghi lại kết quả vào `research/EXPERIMENTS.md`.

---

## 📊 Cách Đóng góp Kết quả

1. **Thử nghiệm** model với dataset tại `data/thichnhathanh.list`
2. **Lưu audio output** vào `samples/outputs/<tên-model>/`
3. **Điền vào template** tại `research/models/template-evaluation.md`
4. **Cập nhật** `research/EXPERIMENTS.md` với kết quả của bạn
5. **Tạo Pull Request** với tiêu đề `[Research] <tên-model> - <mô tả ngắn>`

---

## 🗺️ Roadmap

- [x] Thu thập và tiền xử lý dataset (256 segments)
- [x] Thử nghiệm VieNeu-TTS (kết quả kém)
- [x] Thử nghiệm GPT-SoVITS (đang xử lý lỗi)
- [🔬] Thử nghiệm F5-TTS Vietnamese (zero-shot)
- [ ] Đánh giá định lượng (MOS score)
- [ ] Fine-tune model tốt nhất với toàn bộ dataset
- [ ] Kiểm thử chất lượng cuối cùng

---

## 📚 Tài liệu Tham khảo

- [Bộ dataset Thích Nhất Hạnh gốc](../VibeVoice-community/)
- [Nhật ký thử nghiệm đầy đủ](EXPERIMENTS.md)
- [So sánh kết quả](RESULTS.md)
