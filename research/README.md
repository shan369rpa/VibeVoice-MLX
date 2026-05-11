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

## 🗂️ Nguồn Dữ liệu & Codebase

| Repo | Vai trò | Mô tả |
|---|---|---|
| [VibeVoice-community](../VibeVoice-community/) | 📦 Dataset + Codebase gốc | Community fork bảo tồn toàn bộ codebase VibeVoice sau khi Microsoft gỡ bỏ (xem bối cảnh bên dưới) |

> **📌 Bối cảnh — Tại sao dùng community fork thay vì repo Microsoft gốc?**
>
> - **2025-08-26:** Microsoft open-source VibeVoice bao gồm model **1.5B và 7B** cho phép tổng hợp giọng nói đến 90 phút với tối đa 4 người nói.
> - **2025-09-04:** Microsoft **xóa toàn bộ code TTS** khỏi repo chính thức do phát hiện nhiều trường hợp sử dụng sai mục đích (deepfake, impersonation, disinformation). Repo chính thức hiện chỉ còn shell rỗng.
> - **2025-09-04:** Cộng đồng tạo fork [`vibevoice-community/VibeVoice`](https://github.com/vibevoice-community/VibeVoice) để bảo tồn codebase MIT-licensed, bổ sung thêm **unofficial fine-tuning/training code** mà Microsoft chưa từng phát hành.
> - **Weights model** (`VibeVoice-1.5B`, `VibeVoice-7B`) vẫn còn trên HuggingFace vì không thể "thu hồi" khi đã open-source.
>
> Dự án này sử dụng `vibevoice-community/VibeVoice` làm nền tảng codebase và dataset — đặc biệt là bộ demo voices (`demo/voices/`) chứa giọng mẫu của Sư Ông Thích Nhất Hạnh.
>
> **📦 Lưu trữ Dữ liệu Lớn (External Storage)**
> 
> Để giữ repo Git gọn nhẹ, bộ Dataset thô và toàn bộ Audio Outputs (dung lượng cao) được tách ra lưu trữ độc lập tại thư mục song song:  
> 📍 `~/Documents/GitHub/VibeVoice_Storage/`
>
> | Danh mục | Path trên máy local | Mô tả |
> |---|---|---|
> | **Dataset thô** | `VibeVoice_Storage/thich_nhat_hanh_dataset/` | 256 Audio segments gốc từ Community |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh/` | Output voice cloning version 1 |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh_7b/` | Output dùng Model 7B nguyên bản |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh_7b_lora/` | Thử nghiệm 7B với LoRA adapter |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh_cfg3/` | Kết quả tune CFG scale = 3 |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh_v2/` | Output cải tiến version 2 |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh_v2_lora/` | V2 kết hợp adapter lora |
> | **Gen Output** | `VibeVoice_Storage/outputs_tnh_v2_lora_noprefill/` | V2 + LoRA không dùng prefill logic |
>
> ⚠️ Lưu ý: Chỉ copy sample audio chọn lọc (.wav dung lượng nhỏ) vào thư mục `/samples/` trong repo này để trình bày kết quả so sánh. Không commit toàn bộ Folder raw data.
>
> Sau khi lọc (≥5s, ≥4 từ) từ source dataset thô, còn lại **241 segments** cốt lõi được lưu track dưới Git tại file [`data/thichnhathanh.list`](../data/thichnhathanh.list) — xem chi tiết tại [`data/README.md`](../data/README.md).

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
