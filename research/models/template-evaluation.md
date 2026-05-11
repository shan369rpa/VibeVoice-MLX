# Template Đánh giá Model

> Copy file này, đổi tên thành `<model-name>-evaluation.md` và điền vào.

---

## Thông tin Model

- **Tên model:** 
- **Repo gốc:** 
- **Kiến trúc:** 
- **License:** 
- **Người đánh giá:** @
- **Ngày thử nghiệm:** YYYY-MM-DD

---

## Cấu hình Thử nghiệm

### Dataset
- Số lượng segments sử dụng:
- Tổng thời lượng audio:
- Script xử lý: `data/prepare_data.py`

### Training (nếu có)
- Epochs / Steps:
- Learning rate:
- Batch size:
- Thời gian train:
- Hardware:

### Inference
- Ref audio dùng:
- Ref text:
- Gen text test:
- Speed/temperature settings:

---

## Kết quả

### Điểm đánh giá (1-5 ⭐)

| Tiêu chí | Điểm | Nhận xét |
|---|---|---|
| Độ giống giọng | ⭐⭐⭐ | |
| Phát âm tiếng Việt | ⭐⭐⭐ | |
| Nhịp điệu / ngắt nghỉ | ⭐⭐⭐ | |
| Giọng Huế đặc trưng | ⭐⭐⭐ | |
| **Tổng** | **12/20** | |

### Audio Samples

| File | Mô tả |
|---|---|
| `samples/outputs/<model>/sample_01.wav` | Text thử nghiệm 1 |
| `samples/outputs/<model>/sample_02.wav` | Text thử nghiệm 2 |

---

## Nhận xét Chi tiết

### Điểm mạnh
- 

### Điểm yếu
- 

### Vấn đề kỹ thuật gặp phải
- 

### Khuyến nghị
- [ ] Nên thử fine-tune thêm
- [ ] Nên loại bỏ
- [ ] Cần thêm data

---

## Lỗi & Cách sửa

| Lỗi | Nguyên nhân | Cách sửa |
|---|---|---|
| | | |
