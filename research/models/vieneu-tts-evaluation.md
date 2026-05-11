# Đánh giá Model: VieNeu-TTS

---

## Thông tin Model

- **Tên model:** VieNeu-TTS 0.3B
- **Repo gốc:** [pnnbao97/VieNeu-TTS](https://github.com/pnnbao97/VieNeu-TTS)
- **Kiến trúc:** Codec Language Model + NeuCodec
- **Người đánh giá:** @shan369rpa
- **Ngày thử nghiệm:** 2026-04-08

---

## Cấu hình Thử nghiệm

### Dataset
- Số lượng segments sử dụng: 256 segments gốc → lọc còn ~120 segments
- Script xử lý: Dùng bộ filter regex nội bộ của VieNeu

### Training
- Phương thức: LoRA adapter
- Steps: 5000
- Dtype: bf16
- Hardware: Mac Studio M2 Ultra (192GB RAM), CPU mode

---

## Kết quả

### Điểm đánh giá (1-5 ⭐)

| Tiêu chí | Điểm | Nhận xét |
|---|---|---|
| Độ giống giọng | ⭐⭐ | Giọng nam nhưng không đúng tone, không ra chất Sư Ông |
| Phát âm tiếng Việt | ⭐⭐⭐ | Khá rõ ràng ở các câu phổ biến |
| Nhịp điệu / ngắt nghỉ | ⭐⭐ | Quá nhanh, mang tính chất robot, thiếu sự tĩnh lặng cần thiết |
| Giọng Huế đặc trưng | ⭐ | Không nhận ra bất kỳ âm hưởng Huế nào |
| **Tổng** | **8/20** | |

### Audio Samples
*(Không có do kết quả thực nghiệm quá thấp, không lưu trữ mẫu output)*

---

## Nhận xét Chi tiết

### Điểm mạnh
- Có tài liệu và structure codebase rõ ràng, dễ triển khai step-by-step.
- Phát âm tiếng Việt tốt đối với từ vựng cơ bản.

### Điểm yếu
- Bộ lọc dataset dựa trên regex quá nhạy cảm, loại bỏ hầu như các câu chứa ký tự đặc biệt tiếng Việt làm hụt hẫng đáng kể nguồn data train.
- Khả năng transfer voice không hiệu quả với giọng vùng miền đặc trưng hoặc cadence chậm.

### Khuyến nghị
- [ ] Nên thử fine-tune thêm
- [x] Nên loại bỏ
- [ ] Cần thêm data

---

## Lỗi & Cách sửa

| Lỗi | Nguyên nhân | Cách sửa |
|---|---|---|
| Dataset bị drop nặng | Filter regex quá chặt | Chỉnh sửa code regex filter để chấp nhận unicode tiếng Việt tốt hơn |
