# Đánh giá Model: GPT-SoVITS

---

## Thông tin Model

- **Tên model:** GPT-SoVITS v2Pro
- **Repo gốc:** [RVC-Boss/GPT-SoVITS](https://github.com/RVC-Boss/GPT-SoVITS)
- **Kiến trúc:** Autoregressive GPT + SoVITS acoustic model
- **Người đánh giá:** @shan369rpa
- **Ngày thử nghiệm:** 2026-04-10 → 2026-04-14

---

## Cấu hình Thử nghiệm

### Dataset
- Số lượng segments sử dụng: 241 segments
- Script xử lý: `data/prepare_data.py` (lọc bằng librosa, min_len 5s)
- Cấu trúc file: `.list` (chuyển language tag `vi` → `en` làm trick đánh lừa model)

### Training (nếu có)
- Trạng thái: ⛔ Gặp vấn đề môi trường trong quá trình format/training, chưa đạt phase training thành công.
- Hardware: Mac Studio M2 Ultra (CPU mode do GPU driver dependency issues)

---

## Kết quả

### Trạng thái thử nghiệm
⚠️ **CHƯA HOÀN THÀNH** 

Quá trình test bị chặn hoàn toàn do crash pipeline formatting. Không thể thực hiện inference.

### Điểm đánh giá (dựa trên tiềm năng/thử nghiệm lỗi)

| Tiêu chí | Điểm | Nhận xét |
|---|---|---|
| Khả năng setup | ⭐ | Cực kỳ chật vật trên môi trường MacOS do dependency hell |
| Support tiếng Việt| ⭐⭐ | Phải dùng hack-tag "en", không Native Support |
| Giao diện (GUI) | ⭐⭐⭐ | WebUI dễ thao tác nếu chạy ổn định |

---

## Nhận xét Chi tiết

### Vấn đề kỹ thuật gặp phải
1. Lỗi thiếu file binary `pytorch_model.bin` trong package `chinese-roberta-wwm-ext-large`.
2. Xung đột version giữa `fastapi`, `starlette`, `jinja2` dẫn đến WebUI treo vĩnh viễn.
3. Lỗi `ffmpeg` python binding (thiếu module name 'ffmpeg').
4. Khó khăn trong việc bind module cleanup audio tag cho tiếng Việt.

### Khuyến nghị
- [ ] Nên thử fine-tune thêm
- [x] Nên loại bỏ (hoặc tạm dừng trên MacOS)
- [x] Nên chuyển đổi môi trường (Chạy lại trên Ubuntu/Cloud GPU để skip macOS compatibility issues)

---

## Lỗi & Cách sửa

| Lỗi | Nguyên nhân | Cách sửa |
|---|---|---|
| `ImportError: libmagic` / `ffmpeg` | Thiếu system dependencies | Cài đặt brew `ffmpeg` / `libmagic` và map alias chính xác |
| FastApi crash dashboard | Starlette 1.0 conflict | Pin exact version `fastapi==0.115.4` |
| Model weight missing | HF submodule sync lỏng lẻo | Download manual file `pytorch_model.bin` bỏ vào pretrained models path |
